
create MASTER KEY ENCRYPTION BY PASSWORD = 'coder@coder@29';

create database scoped CREDENTIAL sas_cred
with identity = 'SHARED ACCESS SIGNATURE',
SECRET='';

CREATE EXTERNAL DATA SOURCE dSource1
WITH (
    LOCATION = 'https://synapsestrgg.blob.core.windows.net/azuredemo',
    CREDENTIAL = sas_cred
);

CREATE EXTERNAL FILE FORMAT SynapseCsvFormat1
WITH (  
    FORMAT_TYPE = DELIMITEDTEXT,  
    FORMAT_OPTIONS (  
        FIELD_TERMINATOR = ',' 
    )  
);


CREATE EXTERNAL TABLE etable1 (
    transaction_id varchar(100),
    store_city VARCHAR(100),
    quantity VARCHAR(100),
    unit_price varchar(100)
)
WITH (
    LOCATION = '/csvFile_azure.csv',
    DATA_SOURCE = dSource1,           
    FILE_FORMAT = SynapseCsvFormat1     
);

select * from etable1;

CREATE TABLE etableog (
    transaction_id varchar(100),
    store_city VARCHAR(100),
    quantity VARCHAR(100),
    unit_price varchar(100)
);


COPY INTO etableog
FROM 'https://synapsestrgg.blob.core.windows.net/azuredemo/csvFile_azure.csv'
WITH (
    FILE_FORMAT = SynapseCsvFormat,
    CREDENTIAL = (IDENTITY = 'sas_cred') 
);


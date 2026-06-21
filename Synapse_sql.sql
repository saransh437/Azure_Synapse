
select CURRENT_USER;
drop EXTERNAL DATA SOURCE dSource;
CREATE EXTERNAL DATA SOURCE dSource
WITH (
    LOCATION = 'https://synapsestrgg.blob.core.windows.net/azuredemo'
);

drop EXTERNAL FILE FORMAT SynapseCsvFormat;
CREATE EXTERNAL FILE FORMAT SynapseCsvFormat
WITH (  
    FORMAT_TYPE = DELIMITEDTEXT,  
    FORMAT_OPTIONS (  
        FIELD_TERMINATOR = ',' 
    )  
);

CREATE EXTERNAL TABLE etable (
    transaction_id varchar(100),
    store_city VARCHAR(100),
    quantity VARCHAR(100),
    unit_price varchar(100)
)
WITH (
    LOCATION = '/csvFile_azure.csv',
    DATA_SOURCE = dSource,           
    FILE_FORMAT = SynapseCsvFormat      
);

-- SELECT bulkColumn
-- FROM OPENROWSET (
--     BULK 'employees.json',
--     DATA_SOURCE='dSource',
--     SINGLE_CLOB
-- ) src;
-- import the json data 

select * from etable;

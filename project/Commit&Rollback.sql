											-- COMMIT AND ROLLBACK
use events;

create table if not exists events.accounts(
		accountID int primary key,
        accountHolder varchar(100),
        balance decimal(10, 3)
);

insert into events.accounts (accountID, accountHolder, balance)
values (1, 'Eva Green', 150000.0);

select * from events.accounts;

start transaction;         -- or otherwise use a begin

update events.accounts set balance = balance - 1000 where accountID = 1;

						-- Roll Back are used to the developer makes any mistake then easily give rollback -- it meanse control + Z methods
                        
rollback;

select * from events.accounts;
commit; -- it is the save method must be give the end of program
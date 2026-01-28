

	------------------------------
	------		Schemas		------
	------------------------------

	--Create	Schema	CRM;
	--Go
	--Create	Schema	[Catalog];
	--Go
	--Create	Schema	Agreement;
	--Go
	--Create	Schema	Bill;
	--Go
	--Create	Schema	Finance;
	--Go
	--Create	Schema	Analytics;
	--Go
	--Create	Schema	Usage;
	--Go
	--Create	Schema	Base;
	--Go
	--Create	Schema	Eng;
	--Go
	--Create	Schema	Core;

	--------------------------
	------		Base	------
	--------------------------

	Create	Table	Base.ConnectionType
	(
		Id					Int				Identity			Primary	Key,
		Title				Varchar(10)		Not	Null,
		TimeStamp			TimeStamp
	)

	Insert	Base.ConnectionType
		Values	('Mobile'),
				('LandLine'),
				('Fax')

	Create	Table	Base.[Status]
	(
		Id					Int				Identity			Primary	Key,
		Title				Varchar(10)		Not	Null,
		TimeStamp			TimeStamp
	)

	Insert	Base.[Status]
		Values	('Active'),
				('Inactive'),
				('Suspended')


	Create	Table	Base.Country
	(
		Id					Int				Primary	Key,
		Title				Varchar(10)		Not	Null,
		Code				Varchar(5)		Not	Null,
		TimeStamp			TimeStamp
	)

	Insert	Base.Country
		Values	(1,'Canada'	,'+1'),
				(2,'USA'	,'+1')

	Create	Table	Base.[State]
	(
		Id					Int				Identity				Primary	Key,
		Country_Id			Int				Not	Null				References		Base.Country(Id),
		Title				Varchar(50)		Not	Null,
		Code				Varchar(3)		Not	Null,
		TimeStamp			TimeStamp
	)

	Insert	Base.[State]
		Values	(1,'British Columbis', 'BC'),
				(1,'Alberta','AB'),
				(1,'Manitoba','MB'),
				(1,'New Brunswick','NB'),
				(1,'Newfoundland and Labrador','NL'),
				(1,'Nova Scotia','NS'),
				(1,'Ontario','ON'),
				(1,'Prince Edward Island','PE'),
				(1,'Quebec','QC'),
				(1,'Saskatchewan','SK'),
				(2,'Alabama', '(AL)'),
				(2,'Alaska', '(AK)'),
				(2,'Arizona', '(AZ)'),
				(2,'Arkansas', '(AR)'),
				(2,'California', '(CA)'),
				(2,'Colorado', '(CO)'),
				(2,'Connecticut', '(CT)'),
				(2,'Delaware', '(DE)'),
				(2,'Florida', '(FL)'),
				(2,'Georgia', '(GA)'),
				(2,'Hawaii', '(HI)'),
				(2,'Idaho', '(ID)'),
				(2,'Illinois', '(IL)'),
				(2,'Indiana', '(IN)'),
				(2,'Iowa', '(IA)'),
				(2,'Kansas', '(KS)'),
				(2,'Kentucky', '(KY)'),
				(2,'Louisiana', '(LA)'),
				(2,'Maine', '(ME)'),
				(2,'Maryland', '(MD)'),
				(2,'Massachusetts', '(MA)'),
				(2,'Michigan', '(MI)'),
				(2,'Minnesota', '(MN)'),
				(2,'Mississippi', '(MS)'),
				(2,'Missouri', '(MO)'),
				(2,'Montana', '(MT)'),
				(2,'Nebraska', '(NE)'),
				(2,'Nevada', '(NV)'),
				(2,'New Hampshire', '(NH)'),
				(2,'New Jersey', '(NJ)'),
				(2,'New Mexico', '(NM)'),
				(2,'New York', '(NY)'),
				(2,'North Carolina', '(NC)'),
				(2,'North Dakota', '(ND)'),
				(2,'Ohio', '(OH)'),
				(2,'Oklahoma', '(OK)'),
				(2,'Oregon', '(OR)'),
				(2,'Pennsylvania', '(PA)'),
				(2,'Rhode Island', '(RI)'),
				(2,'South Carolina', '(SC)'),
				(2,'South Dakota', '(SD)'),
				(2,'Tennessee', '(TN)'),
				(2,'Texas', '(TX)'),
				(2,'Utah', '(UT)'),
				(2,'Vermont', '(VT)'),
				(2,'Virginia', '(VA)'),
				(2,'Washington', '(WA)'),
				(2,'West Virginia', '(WV)'),
				(2,'Wisconsin', '(WI)'),
				(2,'Wyoming', '(WY)')

	Create	Table	Base.City
	(
		Id					Int				Identity				Primary	Key,
		State_Id			Int				Not	Null				References		Base.[State](Id),
		Title				Varchar(50)		Not	Null,
		TimeStamp			TimeStamp
	)


	Create	Table	Base.Gender
	(
		Id					Int				Primary	Key,
		Title				Varchar(10)		Not	Null,
		Prefix				Varchar(10)		Not	Null,
		TimeStamp			TimeStamp
	)

	Insert	Base.Gender
		Values	(1,'Male','Mr.'),
				(2,'Female','Ms.'),
				(3,'Non-Binary','Mx.')

	Create	Table	Base.Industry
	(
		Id					Int				Primary	Key,
		Title				Varchar(10)		Not	Null,
		TimeStamp			TimeStamp
	)

	------------------------------------------
	------		Core	-	UserAccount	------
	------------------------------------------

	Create	Table	Core.UserType
	(
		Id					Int				Identity			Primary	Key,
		Title				Varchar(40)		Not	Null,
		TimeStamp			TimeStamp
	)

	Insert	Core.UserType
		Values	('Client'),
				('Admin'),
				('Support'),
				('SuperAdmin')

	Create	Table	Core.UserAccountStatus
	(
		Id					Int				Identity			Primary	Key,
		Title				Varchar(40)		Not	Null,
		TimeStamp			TimeStamp
	)

	Insert	Core.UserAccountStatus
		Values	('Active'),
				('Suspicious'),
				('Force to Change Password'),
				('Locked')

	Create	Table	Core.UserAccount
	(
		Id						Int				Identity			Primary	Key,
		EmailAddress			Varchar(60)		Not	Null,
		HashPassword			Varbinary(256)	Not	Null,
		PasswordSalt			Varbinary(64)	Not	Null,
		UserType_Id				Int				Not	Null			References	Core.UserType(Id),
		UserAccountStatus_Id	Int				Not	Null			References	Core.UserAccountStatus(Id),
		TimeStamp				TimeStamp
	)

	Create	Table	Core.LoginHistory
	(
		Id					Int				Identity			Primary	Key,
		Time				DateTime		Not	Null			Default(GetDate()),
		EmailAddress		Varchar(60)		Not	Null,
		IPAddress			Varchar(15)		Not	Null,
		LoginStatus			Bit				Not	Null,
		FailedLoginAttempts	TinyInt			Not	Null,
		TimeStamp			TimeStamp
	)

	Create	Table	Core.BlockStatus
	(
		Id					Int				Identity			Primary	Key,
		Title				Varchar(40)		Not	Null,
		Description			Varchar(40)		Not	Null,
		TimeStamp			TimeStamp
	)

	Insert	Core.BlockStatus
		Values	('Active',''),
				('Expired',''),
				('Manually Reactivated','')

	Create	Table	Core.BlockLevel
	(
		Id					Int				Identity			Primary	Key,
		Title				Varchar(40)		Not	Null,
		Duration			Int				Not	Null,	--	In	Minutes
		Times				TinyInt			Not	Null,
		Description			Varchar(40)		Not	Null,
		TimeStamp			TimeStamp
	)

	Insert	Core.BlockLevel
		Values	('First Level',		10,			3,	'20 Minutes	for 3 times.'),			
				('Second Level',	60,			2,	'1 Hour for 2 times.'),		
				('Third Level',		1440,		2,	'1 Day for 2 times.'),		
				('Forth Level',		52560000,	1,	'100 Years for Always.')	

	Create	Table	Core.BlockUserAccount
	(
		Id					Int				Identity			Primary	Key,
		UserAccount_Id		Int				Not	Null			References	Core.UserAccount(Id),
		BlockLevel_Id		Int				Not	Null			References	Core.BlockLevel(Id),
		[From]				DateTime		Not	Null,
		[To]				DateTime		Not	Null,
		BlockStatus_Id		Int				Not	Null			References	Core.BlockStatus(Id),
		Description			Varchar(200)	Not	Null,
		TimeStamp			TimeStamp
	)

	Create	Table	Core.BlackList
	(
		Id					Int				Identity			Primary	Key,
		IPAddress			Varchar(15)		Not	Null,
		EmailAddress		Varchar(120)	Not	Null,
		Time				DateTime		Not	Null,
		IsActive			Bit				Not	Null,
		Description			Varchar(200)	Not	Null,
		TimeStamp			TimeStamp
	)

	----------------------------------------------
	------		Core - Permissioning & Log	------
	----------------------------------------------
	
	Create	Table	Core.Entity
	(
		Id					Int				Identity			Primary	Key,
		[Schema]			Varchar(20)		Not	Null,
		Name				Varchar(100)	Not	Null,
		Synonym				Varchar(100)	Not	Null,
		RecordPerPage		TinyInt			Not	Null	Default(80),
		IsActive			Bit				Not	Null,
		TimeStamp			TimeStamp
	)

	

	Create	Table	Core.[Role]
	(
		Id					Int				Identity			Primary	Key,
		Title				Varchar(40)		Not	Null,
		Description			Varchar(400)	Not	Null			Default(''),
		TimeStamp			TimeStamp
	)

	Create	Table	Core.RoleMember
	(
		Id					Int				Identity			Primary	Key,
		UserAccount_Id		Int				Not	Null			References	Core.UserAccount(Id),
		Role_Id				Int				Not	Null			References	Core.[Role](Id),
		TimeStamp			TimeStamp
	)

	Create	Table	Core.RolePermission
	(
		Id					Int				Identity			Primary	Key,
		Role_Id				Int				Not	Null			References	Core.[Role](Id),
		Entity_Id			Int				Not	Null			References	Core.[Entity](Id),
		AddPermission		Bit				Not	Null			Default(0),
		EditPermission		Bit				Not	Null			Default(0),
		DeletePermission	Bit				Not	Null			Default(0),
		ViewIndexPermission	Bit				Not	Null			Default(0),
		ViewLogPermission	Bit				Not	Null			Default(0),
		TimeStamp			TimeStamp
	)

	Create	Table	Core.[Log]
	(
		Id					Int				Identity			Primary	Key,
		EntityName			Varchar(120)	Not	Null,
		RecordID			Int				Not	Null,
		UserAccount_Id		Int				Not	Null			References	Core.UserAccount(Id),
		TimeStamp			TimeStamp
	)

	------------------------------------------------
	-------------		CRM			----------------
	------------------------------------------------

	Create	Table	CRM.Company
	(
		Id					Int				Identity			Primary	Key,
		Name				Varchar(80)		Not	Null,
		LegalName			Varchar(100)	Not	Null,
		RegistrationNumber	Varchar(10)		Not	Null,
		WebSite				Varchar(200)	Not	Null,
		Description			Varchar(800)	Not	Null,
		Status_Id			Int				Not	Null			References	Base.[Status](Id)	Default(1),
		TimeStamp			TimeStamp
	)

	Create	Table	CRM.CompanyAddress
	(
		Id					Int				Identity			Primary	Key,
		Company_Id			Int				Not	Null			References	CRM.Company(Id),
		AddressLine1		Varchar(70)		Not	Null,
		AddressLine2		Varchar(70)		Not	Null			Default(''),
		City_Id				Int				Not	Null			References	Base.City(Id),
		PostalCode			Varchar(7)		Not	Null,
		Status_Id			Int				Not	Null			References	Base.[Status](Id)	Default(1),
		TimeStamp			TimeStamp
	)

	Create	Table	CRM.CompanyConnection	
	(
		Id					Int				Identity			Primary	Key,
		Company_Id			Int				Not	Null			References	CRM.Company(Id),
		Title				Varchar(40)		Not	Null,
		ConnectionType_Id	Int				Not	Null			References	Base.ConnectionType(Id),
		Country_Id			Int				Not	Null			References	Base.Country(Id),
		ConnectionNumber	Varchar(10)		Not	Null,
		ResponsiblePerson	Varchar(120)	Not	Null,
		Description			Varchar(800)	Not	Null,
		Status_Id			Int				Not	Null			References	Base.[Status](Id)	Default(1),
		TimeStamp			TimeStamp
	)

	Create	Table	CRM.CompanyEmail
	(
		Id					Int				Identity			Primary	Key,
		Company_Id			Int				Not	Null			References	CRM.Company(Id),
		EmailAddress		Varchar(100)	Not	Null,
		ResponsiblePerson	Varchar(120)	Not	Null,
		Description			Varchar(800)	Not	Null,
		Status_Id			Int				Not	Null			References	Base.[Status](Id)	Default(1),
		TimeStamp			TimeStamp
	)

	Create	Table	CRM.Employee
	(
		Id					Int				Identity			Primary	Key,
		Company_Id			Int				Not	Null			References	CRM.Company(Id),
		Gender_Id			Int				Not	Null			References	Base.Gender(Id),
		FirstName			Varchar(40)		Not	Null,
		MiddleName			Varchar(40)		Not	Null,
		LastName			Varchar(40)		Not	Null,
		Description			Varchar(500)	Not	Null,
		Status_Id			Int				Not	Null			References	Base.[Status](Id)	Default(1),
		TimeStamp			TimeStamp
	)

	Create	Table	CRM.EmployeeConnection
	(
		Id					Int				Identity			Primary	Key,
		Employee_Id			Int				Not	Null			References	CRM.Employee(Id),
		Position			Varchar(140)	Not	Null,
		ConnectionType_Id	Int				Not	Null			References	Base.ConnectionType(Id),
		Country_Id			Int				Not	Null			References	Base.Country(Id),
		ConnectionNumber	Varchar(10)		Not	Null,
		Description			Varchar(800)	Not	Null,
		Status_Id			Int				Not	Null			References	Base.[Status](Id)	Default(1),
		TimeStamp			TimeStamp
	)

	Create	Table	CRM.EmployeeEmail
	(
		Id					Int				Identity			Primary	Key,
		Employee_Id			Int				Not	Null			References	CRM.Employee(Id),
		EmailAddress		Varchar(100)	Not	Null,
		Description			Varchar(800)	Not	Null,
		Status_Id			Int				Not	Null			References	Base.[Status](Id)	Default(1),
		TimeStamp			TimeStamp
	)

	Create	Table	CRM.EmployeeAddress
	(
		Id					Int				Identity			Primary	Key,
		Employee_Id			Int				Not	Null			References	CRM.Employee(Id),
		AddressLine1		Varchar(70)		Not	Null,
		AddressLine2		Varchar(70)		Not	Null			Default(''),
		City_Id				Int				Not	Null			References	Base.City(Id),
		PostalCode			Varchar(7)		Not	Null,
		Status_Id			Int				Not	Null			References	Base.[Status](Id)	Default(1),
		TimeStamp			TimeStamp
	)

	Create	Table	CRM.ClientType
	(
		Id					Int				Identity			Primary	Key	,
		Title				Varchar(10)		Not	Null,
		Description			Varchar(400)	Not	Null			Default(''),	
		TimeStamp			TimeStamp
	)

	Insert	CRM.ClientType
		Values	(1,'Individual'),
				(2,'Company')

	Create	Table	CRM.Client
	(
		Id					Int				Identity			Primary	Key,
		Company_Id			Int				Not	Null			References	CRM.Company(Id),
		Title				Varchar(200)	Not	Null,
		ClientType_Id		Int				Not	Null			References	CRM.ClientType(Id),
		BCHyderoCaseNumber	Varchar(10)		Not	Null,			--	BCHyderoCaseNumber DataType ( ? )
		Status_Id			Int				Not	Null			References	Base.[Status](Id)	Default(1),
		Description			Varchar(400)	Not	Null,
		TimeStamp			TimeStamp
	)

	Create	Table	CRM.IndividualClient
	(
		Id					Int				Primary	Key			References	CRM.Client(Id),
		Gender_Id			Int				Not	Null			References	Base.Gender(Id),
		FirstName			Varchar(40)		Not	Null,
		MiddleName			Varchar(40)		Not	Null,
		LastName			Varchar(40)		Not	Null,
		DateOfBirth			Date			Not	Null,
		TimeStamp			TimeStamp
	)

	Create	Table	CRM.CompanyClient
	(
		Id					Int				Primary	Key			References	CRM.Client(Id),
		Name				Varchar(100)	Not	Null,
		LegalName			Varchar(100)	Not	Null,
		Industry_Id			Int				Not	Null			References	Base.Industry(Id),
		TimeStamp			TimeStamp
	)


	--Create	Table	Agreement.[Contract]   ????? Does it required?
	--(
	--	Id					Int				Identity			Primary	Key,
	--	Client_Id			Int				Not	Null			References	CRM.Client(Id),

	--	TimeStamp			TimeStamp
	--)

	----------------------------------
	------		Engineering		------
	----------------------------------

	Create	Table	Eng.ProjectStatus
	(
		Id					Int				Identity			Primary	Key,
		Title				Varchar(100)	Not	Null,
		TimeStamp			TimeStamp
	)

	Insert	Eng.ProjectStatus
		Values	('Planned'),
				('Active'),
				('OnHold'),
				('Running ( Completed )'),
				('Closed ( Discountinued )')

	Create	Table	Eng.Project
	(
		Id					Int				Identity			Primary	Key,
		Client_Id			Int				Not	Null			References	CRM.Client(Id),
		ProjectStatus_Id	Int				Not	Null			References	Base.[Status](Id)	Default(1),
		StartDate			Date			Not	Null,
		StatusDescription	Varchar(200)	Not	Null,
		Description			Varchar(500)	Not	Null,
		TimeStamp			TimeStamp
	)

	Create	Table	Eng.SourceType
	(
		Id					Int				Identity			Primary	Key,
		Title				Varchar(40)		Not	Null,
		TimeStamp			TimeStamp
	)

	Insert	Eng.SourceType
		Values	('BC Hydro'),
				('Inverter')

	Create	Table	Eng.ClientConsumptionHistrory
	(
		Id					Int				Identity			Primary	Key,
		Client_Id			Int				Not	Null			References		CRM.Client(Id),
		SourceType_Id		Int				Not	Null			References		Eng.SourceType(Id),
		Date				Date			Not	Null,
		Time				Time			Not	Null,
		ConsumptionValue	Decimal(5,2)	Not	Null,	--	Value Data Types ( ? )
		TimeStamp			TimeStamp
	)

	Create	Table	Eng.BESSBrand
	(
		Id					Int				Identity			Primary	Key,
		Title				Varchar(40)		Not	Null,
		Description			Varchar(300)	Not	Null,
		TimeStamp			TimeStamp
	)

	Create	Table	Eng.BESS
	(
		Id					Int				Identity			Primary	Key,
		ModelTitle			Varchar(40)		Not	Null,
		BESSBrand_Id		Int				Not	Null			References	Eng.BESSBrand(Id),

		TimeStamp			TimeStamp
	)

	Create	Table	Eng.InverterBrand
	(
		Id					Int				Identity			Primary	Key,
		Title				Varchar(40)		Not	Null,
		Description			Varchar(300)	Not	Null,
		TimeStamp			TimeStamp
	)

	Create	Table	Eng.Inverter
	(
		Id					Int				Identity			Primary	Key,
		ModelTitle			Varchar(40)		Not	Null,
		InverterBrand_Id	Int				Not	Null			References	Eng.InverterBrand(Id),

		TimeStamp			TimeStamp
	)

	Create	Table	Eng.PVBrand
	(
		Id					Int				Identity			Primary	Key,
		Title				Varchar(40)		Not	Null,
		Description			Varchar(300)	Not	Null,
		TimeStamp			TimeStamp
	)

	Create	Table	Eng.PV
	(
		Id					Int				Identity			Primary	Key,
		ModelTitle			Varchar(40)		Not	Null,
		PVBrand_Id			Int				Not	Null			References	Eng.PVBrand(Id),

		TimeStamp			TimeStamp
	)

	-------------------------------------------------------------------------------------------------------------------------
	--	Eng.ClientConsumptionHistrory => ( ProjectAnalyse : [Process] ) => ProjectSpecification => Project EndPoints
	-------------------------------------------------------------------------------------------------------------------------


	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

		--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)

	--Create	Table	Sch.Table
	--(
	--	Id					Int				Identity			Primary	Key,

	--	TimeStamp			TimeStamp
	--)
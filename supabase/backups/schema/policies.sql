schemaname	tablename	policyname	permissive	roles	cmd	qual	with_check
public	businesses	Authenticated users can manage businesses	PERMISSIVE	{authenticated}	ALL	((auth.jwt() ->> 'email'::text) = 'elisheva92121@gmail.com'::text)	((auth.jwt() ->> 'email'::text) = 'elisheva92121@gmail.com'::text)
public	businesses	Public can view published businesses	PERMISSIVE	{public}	SELECT	(published = true)	null
public	neighborhoods	Public can read published neighborhoods	PERMISSIVE	{anon,authenticated}	SELECT	(published = true)	null
public	neighborhoods	Seman owner can manage neighborhoods	PERMISSIVE	{authenticated}	ALL	(lower(COALESCE((auth.jwt() ->> 'email'::text), ''::text)) = 'elisheva92121@gmail.com'::text)	(lower(COALESCE((auth.jwt() ->> 'email'::text), ''::text)) = 'elisheva92121@gmail.com'::text)
public	seman_audience_categories	Public can read audience categories	PERMISSIVE	{anon,authenticated}	SELECT	(published = true)	null
public	seman_audience_categories	Seman owner can manage audience categories	PERMISSIVE	{authenticated}	ALL	((auth.jwt() ->> 'email'::text) = 'elisheva92121@gmail.com'::text)	((auth.jwt() ->> 'email'::text) = 'elisheva92121@gmail.com'::text)
public	seman_recommendations	Public can read published recommendations	PERMISSIVE	{anon,authenticated}	SELECT	(published = true)	null
public	seman_recommendations	Seman owner can manage recommendations	PERMISSIVE	{authenticated}	ALL	((auth.jwt() ->> 'email'::text) = 'elisheva92121@gmail.com'::text)	((auth.jwt() ->> 'email'::text) = 'elisheva92121@gmail.com'::text)
public	seman_settings	Public can read Seman display settings	PERMISSIVE	{anon,authenticated}	SELECT	TRUE	null
public	seman_settings	Seman owner can manage settings	PERMISSIVE	{authenticated}	ALL	((auth.jwt() ->> 'email'::text) = 'elisheva92121@gmail.com'::text)	((auth.jwt() ->> 'email'::text) = 'elisheva92121@gmail.com'::text)
public	seman_site_content	Public can read site content	PERMISSIVE	{anon,authenticated}	SELECT	TRUE	null
public	seman_site_content	Seman owner can manage site content	PERMISSIVE	{authenticated}	ALL	(lower(COALESCE((auth.jwt() ->> 'email'::text), ''::text)) = 'elisheva92121@gmail.com'::text)	(lower(COALESCE((auth.jwt() ->> 'email'::text), ''::text)) = 'elisheva92121@gmail.com'::text)

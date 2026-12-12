DROP TABLE IF EXISTS denoncour1.published;
CREATE TABLE denoncour1.published (
    id BIGINT NOT NULL,
    title VARCHAR(255),
    link VARCHAR(500),
    summary VARCHAR(999),
    style VARCHAR(100),
    pub_date DATE,
    created_at TIMESTAMP(6) NOT NULL,
    updated_at TIMESTAMP(6) NOT NULL,
    image VARCHAR(500)
);

LABEL ON TABLE denoncour1.published
    IS 'Published articles';

LABEL ON COLUMN denoncour1.published.id
    TEXT IS 'Unique article identifier';
LABEL ON COLUMN denoncour1.published.title
    TEXT IS 'Title of the published article';
LABEL ON COLUMN denoncour1.published.link
    TEXT IS 'URL of the published article';
LABEL ON COLUMN denoncour1.published.summary
    TEXT IS 'Summary of the published article';
LABEL ON COLUMN denoncour1.published.style
    TEXT IS 'Writing style or content category';
LABEL ON COLUMN denoncour1.published.pub_date
    TEXT IS 'Date the article was published';
LABEL ON COLUMN denoncour1.published.created_at
    TEXT IS 'Timestamp when the record was created';
LABEL ON COLUMN denoncour1.published.updated_at
    TEXT IS 'Timestamp when the record was last updated';
LABEL ON COLUMN denoncour1.published.image
    TEXT IS 'URL of the article image';


INSERT INTO denoncour1.published (id, title, link, summary, style, pub_date, created_at, updated_at, image)
	values (1, 'Our Boring Chickens: Hatchet, Quarter, and Ghost', 'https://medium.com/@dondenoncourt/our-boring-chickens-hatchet-quarter-and-ghost-16c55e9a5fa8', 'My wife wanted bees and chickens. Ten years ago we got the bees. But, for chickens, we had to move out of the county.', 'post', '2022-05-24', '2025-12-13 14:42:56.686111', '2025-12-13 14:42:56.686111', 'boring_chickens.jpg'), 
	(2, 'Cardiac Karate', 'https://medium.com/@dondenoncourt/cardiac-kata-610d2ce0df08', 'Myocardial infarction. Heart attack. That’s not what I had. I coped with surgery and did rehab reinvigorating my decades of karate training.', 'post', '2021-09-15', '2025-12-13 14:42:56.688527', '2025-12-13 14:42:56.688527', 'heart.jpg'),
	(3, 'I am a Fat Person', 'https://medium.com/@dondenoncourt/i-am-a-fat-person-c3167b843040', 'I have been battling fat all my life. I discuss various diets, philosophies, and a recent solution with intermittent fasting', 'post', '2020-01-19', '2025-12-13 14:42:56.689721', '2025-12-13 14:42:56.689721', 'fat_dad.jpg'), 
	(4, 'To All the [Ugly] Cars I Loved Before', 'https://medium.com/@dondenoncourt/to-all-the-ugly-cars-i-loved-before-778e2ecb0849', 'I have had a hate-hate relationship with cars all my life from a Ford Falcon to the Millenium Falcon.', 'post', '2019-02-19', '2025-12-13 14:42:56.690648', '2025-12-13 14:42:56.690648', 'ford_falcon.jpg'), 
	(5, 'One Too Many Monitors', 'https://dev.to/dondenoncourt/one-too-many-monitors-53fi', 'Pontificating on my use of just a laptop with no external monitors.', 'post', '2019-01-06', '2025-12-13 14:42:56.69159', '2025-12-13 14:42:56.69159', 'chicken_coder.png'), 
	(6, 'The Donut Scam', 'https://dev.to/dondenoncourt/the-donut-scam-1c11', 'True confessions of how I scammed donuts from innocent ladies at work in the 1980s', 'post', '2020-01-06', '2025-12-13 14:42:56.692538', '2025-12-13 14:42:56.692538', 'box_of_donuts.jpg'), 
	(7, 'A Fictional Account of How I Invented React', 'https://www.simplethread.com/how-i-invented-react/', 'This tongue-in-cheek post covers how I began to "develop a simplified perspective of why React was created and how it was implemented', 'post', NULL, '2025-12-13 14:42:56.69341', '2025-12-13 14:42:56.69341', 'react_fiction.jpg'), 
	(8, 'Total Recall:: How to Memorize a Technical Book', 'https://www.simplethread.com/total-recall-memorize-a-tech-book/', 'This post covers how to use the memory palace technique to memorize technical books.', 'post', '2018-01-01', '2025-12-13 14:42:56.694394', '2025-12-13 14:42:56.694394', 'total_recall.jpg'), 
	(9, 'Relearning to Learn', 'https://www.infoq.com/articles/relearning-learn/', 'This post covers a variety of techniques on how to learn better and faster.', 'post', '2017-12-07', '2025-12-13 14:42:56.695401', '2025-12-13 14:42:56.695401', 'learning.jpg'), 
	(10, 'Retiring Mainframe Programmers: Should I Care?', 'https://www.infoq.com/articles/retiring-mainframe-programmers', 'Mainframe developers are not just retiring, they are expiring -- and young developers have little interest in mainframe careers.', 'post', '2017-10-11', '2025-12-13 14:42:56.696426', '2025-12-13 14:42:56.696426', 'retiring_coders.jpg'), 
	(11, 'kOldies in Tech: Hiring and Getting Hired', 'https://www.infoq.com/articles/tech-oldies-hiring', 'I write from my experience and heart on the subject of hiring and getting hired. I’m writing for two audiences: Oldies looking for work and Youngies doing the hiring.', 'post', '2017-09-06', '2025-12-13 14:42:56.69738', '2025-12-13 14:42:56.69738', 'old_man_on_bench.jpg'), 
	(12, 'On Getting Old(er) in Tech', 'https://www.infoq.com/presentations/developer-aging', 'I present on how to stay relevant in the tech industry, ways to keep coding skills sharp, no matter how old we are, perspectives for technical growth and how to be a lifelong learner.', 'presentation', '2017-06-01', '2025-12-13 14:42:56.698277', '2025-12-13 14:42:56.698277', 'older_speaker.jpg'), 
	(13, 'Show Up for Work and Don''t Steal', 'https://corgibytes.com/blog/2017/03/21/show-up-dont-steal/', 'This article really is about how I think a coder should "show up for work." It has some fun with a story about one of my sons, who is now a Director at Harris Williams, an M&A firm.', 'post', '2017-03-17', '2025-12-13 14:42:56.699164', '2025-12-13 14:42:56.699164', 'inventory.jpg'), 
	(14, 'On Getting Old(er) in Tech', 'https://dev.to/corgibytes/on-getting-older-in-tech', 'My life story of four decades of development and how I stay competitive. This post was read by half a million people within one month of publication.', 'post', '2016-12-05', '2025-12-13 14:42:56.700042', '2025-12-13 14:42:56.700042', 'getting_older.jpg'), 
	(15, 'My Quest for Mediocrity', 'https://corgibytes.com/blog/2016/08/30/quest-for-mediocrity/', 'My tongue-in-cheek strategy for self-improvement by surrounding myself with better-than-average developers.', 'post', '2016-08-30', '2025-12-13 14:42:56.701012', '2025-12-13 14:42:56.701012', 'matthew-kalapuch-7psXKRl2amU-unsplash.jpg'), 
	(16, 'I Lied About My Role Model in a Job Interview', 'https://corgibytes.com/blog/2015/10/25/role-model/', 'The title is true but it is click bait. It really is about my real role model and mentor.', 'post', '2015-10-25', '2025-12-13 14:42:56.701992', '2025-12-13 14:42:56.701992', 'mentor.jpg');

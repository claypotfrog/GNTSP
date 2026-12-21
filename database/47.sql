delete from settings where name in ('show_read_audio','show_details_audio','show_vocab_audio','vocab_autoplay','auto_vocab')
insert or ignore into settings (name,value) select 'greek_big_chapters', coalesce((select value from settings where name = 'big_chapters'),'1')
insert or ignore into settings (name,value) select 'leb_big_chapters', coalesce((select value from settings where name = 'big_chapters'),'1')
delete from settings where name = 'big_chapters'
insert or ignore into settings (name,value) values ('greek_show_references','1')
insert or ignore into settings (name,value) values ('leb_show_references','1')
ALTER TABLE themes ADD COLUMN danger TEXT NOT NULL DEFAULT '200,35,35'
UPDATE themes SET danger = '255,95,95' WHERE mode = 'dark'
UPDATE themes SET danger = '255,0,0' WHERE name IN ('Autumn','Coffee','Sunset','Valentine') AND mode = 'dark'
UPDATE themes SET danger = '150,0,0' WHERE name IN ('Autumn','Sunset','Valentine') AND mode = 'light'
UPDATE themes SET danger = '204,0,0' WHERE name = 'Coffee' AND mode = 'light'
insert or ignore into settings (name,value) values ('last_sync_time','0')
insert or ignore into settings (name,value) values ('hilite_keep_word','0')

update verbparts set parts = '-, ἐλευθερώσω, ἠλευθέρωσα, -, -, ἠλευθερώθην' where lemma = 'ἐλευθερόω'
update dictionary set gloss = 'better/best, more/most excellent', lookup = 'κρειττων,κρεισσων' where lemma = 'κρείττων'
update settings set value = value || '111' where name = 'noun_review' and length(value) = 3 and value <> '000'
update settings set value = '000000' where name = 'noun_review' and value = '000'

delete from settings where name = 'show_scrollbuttons'
INSERT OR IGNORE INTO dictionary (lemma, pos, lookup, display, gloss, count, strongs) VALUES ('', '', '', '', '', 0, '0')
UPDATE dictionary SET count = 320 WHERE lemma = 'οἶδα'
UPDATE dictionary SET count = 452 WHERE lemma = 'ὁράω'
update vocab set listnum = 49, count = 0 where listID = 8 and listnum = 29 and lemma = 'ἀκριβῶς'
update vocab set listnum = 52, count = 0 where listID = 8 and listnum = 43 and lemma = 'βάτος'
update vocab set listnum = 65, count = 0 where listID = 8 and listnum = 49 and lemma = 'ἀποσπάω'
delete from vocab where listID = 8 and listnum = 79 and lemma = 'Ἀράμ'
insert or ignore into settings (name,value) values ('chp_vs_separator','0')
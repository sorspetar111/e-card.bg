None selected 

Skip to content
Using Gmail with screen readers

1 of 7,199
Задачи Backend Developer - И-КАРД ООД
Inbox

rpalov@e-card.bg
Attachments
2:09 PM (2 hours ago)
to me

Здравей,

Благодарим ти за интереса към позицията при нас! За да можем да преценим
уменията ти, сме подготвили следните 2 задачи. Моля да върнеш отговор с
ориентировъчно време което смяташ, че ти е нужно за справянето на
задачите.


              Задача 1: Импортиране и обработка на данни с Perl и MariaDB

              Напиши Perl скрипт |*import_data.pl*|, който:

         1. Приема като параметър CSV файл (например |perl import_data.pl
            games.csv|).
         2. Приема като параметър CSV файл (например |perl import_data.pl
            betting_info.csv|).
         3. Прочита данните и ги записва в две отделни таблици в Mysql.


              След това друг скрипт |analyst.pl|, който:

         1. Чете данните от вече създадените таблици.
         2. Генерира нов CSV файл със следната информация за всяка игра
описани
            в report.csv
         3. Резултатите трябва да бъдат сортирани във възходящ ред по
RTP.





              Задача 2: Мини игра с печелившо число

              Напиши Perl скрипт |lottery.pl|, който:

         1. Приема *параметър число* от 1 до 9 (например |perl lottery.pl
5|).
         2. Има *конфигурация в един hash* (от 1 до 9 като ключове,
стойности =
            награди между 1 и 100).
         3. Генерира масив от *9 hash-а*, като точно един от тях е
маркиран като
            *печеливш*
         4. При въвеждане на число от промпта (|STDIN|):
                Ако въведеното число съвпадне с печелившия индекс –
показва:
                            Печелите X стойността от конфигурацията!
                            Искате ли да продължите и да удвоите
печалбата? (y/n)
                 Ако отговори *n* → |Честито! Вие спечелихте X стойноста!
и
            скрипта приключва
            |    Ако отговори *y* → хвърля се шанс 50% (random 0 или 1):
                           Ако загуби → |Вие загубихте!
            |              Ако спечели → |Честито! Вие спечелихте X*2
стойността!|
         5. На всяко пускане скриптът *записва в таблица
|playground_history|* в
            Mysql:
                 с колони:
             1. recno ( auto_increment ) ,
             2. game_id → произволно 6-цифрено число за всяка игра,
             3. generated_array → запазва целия масив от 9 хеша (JSON или
                serialize),
             4. input_number → какво число е въвел потребителят,
             5. multiplicator → дали е играл за удвояване (y/n),
             6. total_win_amount → колко е спечелил накрая


              След това друг скрипт |lottеry_stats.pl|, който принтира:

          * Брой игри
          * Средна печалба
          * Брой игри с мултипликатор
          * Процент игри с мултипликатор
          * Най-голяма загуба
          * Най-голяма печалба
          * Нетен резултат (печалба - загуба)




Във връзка с предоставените две задачи, имаш пълна свобода за творческо
развитие на условията, включително възможността за добавяне на
допълнителни параметри, ограничения и спецификации, които биха
допринесли за по-задълбочено и всеобхватно решение на поставените
проблеми.



Изпращам ти линкове с полезно инфо:


Galera Cluster:
           https://galeracluster.com/library/documentation/

FreeBSD:
           https://docs.freebsd.org/en/books/handbook/
           http://daemonforums.org/
           https://www.youtube.com/watch?v=IqmPPfr_DwY

https://www.youtube.com/channel/UCxwcmRAmBRzZMNS37dCgmHA/videos


Perl:
           https://www.perl.org/docs.html

https://www.youtube.com/watch?v=yoKe6vA4I2M&list=PLrCZzMib1e9pJchUR-KGNJvz2BA6XjIPr

https://www.youtube.com/watch?v=kNjqVZOXYE4&list=PLWPirh4EWFpE0UEJPQ2PUeXUfvJDhPqSD


http://www.freetechbooks.com/beginning-perl-t366.html+

https://www.amazon.co.uk/Beginning-Perl-Programmer-Simon-Cozens/dp/1861003145


Ако имаш въпроси – пиши свободно.

Поздрави,
Румен Палов
CTO
E-CARD LTD.


 6 Attachments
  •  Scanned by Gmail
Preview YouTube video How to install freeBSD 12.1 plus XFCE desktop and basic applications.Preview YouTube video How to install freeBSD 12.1 plus XFCE desktop and basic applications.

Preview YouTube video 1. Perl. ВведениеPreview YouTube video 1. Perl. Введение

Preview YouTube video Perl - IntroductionPreview YouTube video Perl - Introduction


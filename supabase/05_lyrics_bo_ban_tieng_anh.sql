-- 05_lyrics_bo_ban_tieng_anh.sql — sinh bởi scripts/import-gai-area.mjs, không sửa tay.
-- Bỏ bản dịch tiếng Anh do fan làm đã bị nhập nối sau lời gốc (10 bài).
-- Mỗi câu chỉ sửa khi lời vẫn y nguyên bản nhập cũ: lời đã sửa trong admin không bị đụng. Chạy lại an toàn.
-- Chạy sau 04_import.sql.
begin;
update public.performances set lyrics = '[Verse 1: Thái VG, OSAD, Cheng, Neko Lê]
Trên vai anh mang theo lá cờ
Đam mê trong tim không thể xoá mờ
Đập tan đi tất cả nghi ngờ
Every year, I do it bigger (Hey)
Không có giấc mơ nào quá cỡ
Giới hạn tạo ra để phá vỡ
Kho báu còn chờ phía xa bờ
Nên không thể chợp mắt trước ba giờ (Ah)
Ta vò nát hàng trăm bản nháp
Để bây giờ phác lên những kiệt tác
Mồ hôi đổ như dòng thác
Thì ra là biện pháp tạo nên những trác tuyệt khác
Bao nhiêu năm, quanh ta không ai
Nay anh em ta qua chông gai
Đưa hai tay lên cao, we make it *vỗ tay* *vỗ tay*

[Verse 2: 14 Casper, Mew Amazing, Hô Đông Quan, Thái Lê Minh Hiếu, Đại Nghĩa]
Một mình một thương, một thân này can trường
Có lắm điều phi thường, chớp mắt thời cơ lại tới
Tổn thương thì thân này cũng đã quen rồi
Góc tối này quen rồi, chương hai đã đến hồi mới
Và bầu trời rộng lớn ấy cũng giống như hôm nào, call me by fire
Con tim ta đang bùng cháy
Ta kéo trời lên bằng tay
Bình minh rực rỡ từ đây
Vạn vật đổi thay khi ta bước qua

[Pre-Chorus: Duy Khánh, BB Trần, Lê Xuân Tiền, Hoàng Rob]
Ta bước qua cánh cửa mới
Vượt qua giông tố, trùng khơi
Cùng vươn mình qua tầng mây xanh
Tìm ngọn lửa mặt trời
Ta bước qua những ranh giới
Tận cùng đường biên thế giới
Nơi đam mê dẫn lối

[Chorus: Đinh Mạnh Ninh, Trịnh thăng Bình, Thanh Duy, Jun Phạm]
Nếu như ngày mai chỉ còn lại
Giá băng và hoang vu tăm tối
Nói đi, liệu trong ta còn gì?
Khi giấc mơ lụi tàn
Mọi thứ đã muộn màng
Vượt ngàn chông gai
Tái sinh và không quay đầu lại
Bước đi và không còn sợ hãi
Tái sinh để thấy ta tồn tại
Không thể quay đầu lại
Ta sẽ không ngần ngại
Vượt ngàn chông gai

[Verse 3: Thơm (Da LAB), Thỏ(Da LAB), Tùng Mint, Phùng Minh Cương, K.O, Toki Thành Thỏ]
Chông gai đã quen rồi, nhanh chân lên thôi
Hạt mầm ngày nào giờ đâm chồi, vươn đi muôn nơi
Nếu không thể nói hết bằng lời, ta dùng tới tay chân bè phối
Nhờ tới cả trăm ngàn người, mời vào chơi
Yeah, you know Vietnamese, we trông ngầu
Dù là bất cứ nơi đâu, luôn ngẩng đầu
Một dòng máu nóng lan tỏa khắp năm châu
Từ lửa khói và những vết thương sâu
Sinh ra đã là kẻ bất khuất
Sợ gì hơn thua hay là mất chất

[Pre-Chorus: Vương Anh Tú, Nguyễn Văn Chung, Dũng DT, Thuận Nguyễn]
Ta bước qua cánh cửa mới
Vượt qua giông tố, trùng khơi
Cùng vươn mình qua tầng mây xanh
Tìm ngọn lửa mặt trời
Ta bước qua những ranh giới
Tận cùng đường biên thế giới
Nơi đam mê dẫn lối

[Chorus: IT''S CHARLES., Hà An Huy, Will & Huỳnh Lập]
Nếu như ngày mai chỉ còn lại
Giá băng và hoang vu tăm tối
Nói đi, liệu trong ta còn gì?
Khi giấc mơ lụi tàn
Mọi thứ đã muộn màng
Vượt ngàn chông gai
Tái sinh và không quay đầu lại
Bước đi và không còn sợ hãi
Tái sinh để thấy ta tồn tại
Không thể quay đầu lại
Ta sẽ không ngần ngại
Vượt ngàn chông gai

[Breakdown: All]
Chông gai (Oh-oh, oh-oh-oh-oh-oh)
(Oh-oh, oh-oh-oh-oh-oh)
Chông gai (Oh-oh, oh-oh-oh-oh-oh)
(Oh-oh, oh-oh-oh-oh-oh)
Chông gai, chông gai, chông gai
Chông gai, chông gai, chông gai

[Bridge: Hoàng Dũng, Đông Hùng, Hoàng Tôn, All]
Ngàn vì sao kia đang nhắc tên ta, in trên bầu trời bao la
Ngàn vì sao kia mang theo khát vọng đến nơi xa
Liệu ta sẽ để cho thời gian chôn vùi
Mặc cho tháng năm sẽ tàn phai mãi mãi?
Ngàn chông gai, một giấc mơ
Vượt ngàn chông gai

[Chorus: All]
Nếu như ngày mai chỉ còn lại
Giá băng và hoang vu tăm tối
Nói đi, liệu trong ta còn gì?
Khi giấc mơ lụi tàn
Mọi thứ đã muộn màng
Vượt ngàn chông gai
Tái sinh và không quay đầu lại
Bước đi và không còn sợ hãi
Tái sinh để thấy ta tồn tại
Không thể quay đầu lại
Ta sẽ không ngần ngại
Vượt ngàn chông gai

[Outro: All]
(Woah-oh, oh-oh-oh-oh-oh)
(Woah-oh, oh-oh-oh-oh-oh)
Vượt ngàn chông gai
(Woah-oh, oh-oh-oh-oh-oh)
(Woah-oh, oh-oh-oh-oh-oh)
Vượt ngàn chông gai' where slug = 'hoa-tam' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and lyrics = '[Verse 1: Thái VG, OSAD, Cheng, Neko Lê]
Trên vai anh mang theo lá cờ
Đam mê trong tim không thể xoá mờ
Đập tan đi tất cả nghi ngờ
Every year, I do it bigger (Hey)
Không có giấc mơ nào quá cỡ
Giới hạn tạo ra để phá vỡ
Kho báu còn chờ phía xa bờ
Nên không thể chợp mắt trước ba giờ (Ah)
Ta vò nát hàng trăm bản nháp
Để bây giờ phác lên những kiệt tác
Mồ hôi đổ như dòng thác
Thì ra là biện pháp tạo nên những trác tuyệt khác
Bao nhiêu năm, quanh ta không ai
Nay anh em ta qua chông gai
Đưa hai tay lên cao, we make it *vỗ tay* *vỗ tay*

[Verse 2: 14 Casper, Mew Amazing, Hô Đông Quan, Thái Lê Minh Hiếu, Đại Nghĩa]
Một mình một thương, một thân này can trường
Có lắm điều phi thường, chớp mắt thời cơ lại tới
Tổn thương thì thân này cũng đã quen rồi
Góc tối này quen rồi, chương hai đã đến hồi mới
Và bầu trời rộng lớn ấy cũng giống như hôm nào, call me by fire
Con tim ta đang bùng cháy
Ta kéo trời lên bằng tay
Bình minh rực rỡ từ đây
Vạn vật đổi thay khi ta bước qua

[Pre-Chorus: Duy Khánh, BB Trần, Lê Xuân Tiền, Hoàng Rob]
Ta bước qua cánh cửa mới
Vượt qua giông tố, trùng khơi
Cùng vươn mình qua tầng mây xanh
Tìm ngọn lửa mặt trời
Ta bước qua những ranh giới
Tận cùng đường biên thế giới
Nơi đam mê dẫn lối

[Chorus: Đinh Mạnh Ninh, Trịnh thăng Bình, Thanh Duy, Jun Phạm]
Nếu như ngày mai chỉ còn lại
Giá băng và hoang vu tăm tối
Nói đi, liệu trong ta còn gì?
Khi giấc mơ lụi tàn
Mọi thứ đã muộn màng
Vượt ngàn chông gai
Tái sinh và không quay đầu lại
Bước đi và không còn sợ hãi
Tái sinh để thấy ta tồn tại
Không thể quay đầu lại
Ta sẽ không ngần ngại
Vượt ngàn chông gai

[Verse 3: Thơm (Da LAB), Thỏ(Da LAB), Tùng Mint, Phùng Minh Cương, K.O, Toki Thành Thỏ]
Chông gai đã quen rồi, nhanh chân lên thôi
Hạt mầm ngày nào giờ đâm chồi, vươn đi muôn nơi
Nếu không thể nói hết bằng lời, ta dùng tới tay chân bè phối
Nhờ tới cả trăm ngàn người, mời vào chơi
Yeah, you know Vietnamese, we trông ngầu
Dù là bất cứ nơi đâu, luôn ngẩng đầu
Một dòng máu nóng lan tỏa khắp năm châu
Từ lửa khói và những vết thương sâu
Sinh ra đã là kẻ bất khuất
Sợ gì hơn thua hay là mất chất

[Pre-Chorus: Vương Anh Tú, Nguyễn Văn Chung, Dũng DT, Thuận Nguyễn]
Ta bước qua cánh cửa mới
Vượt qua giông tố, trùng khơi
Cùng vươn mình qua tầng mây xanh
Tìm ngọn lửa mặt trời
Ta bước qua những ranh giới
Tận cùng đường biên thế giới
Nơi đam mê dẫn lối

[Chorus: IT''S CHARLES., Hà An Huy, Will & Huỳnh Lập]
Nếu như ngày mai chỉ còn lại
Giá băng và hoang vu tăm tối
Nói đi, liệu trong ta còn gì?
Khi giấc mơ lụi tàn
Mọi thứ đã muộn màng
Vượt ngàn chông gai
Tái sinh và không quay đầu lại
Bước đi và không còn sợ hãi
Tái sinh để thấy ta tồn tại
Không thể quay đầu lại
Ta sẽ không ngần ngại
Vượt ngàn chông gai

[Breakdown: All]
Chông gai (Oh-oh, oh-oh-oh-oh-oh)
(Oh-oh, oh-oh-oh-oh-oh)
Chông gai (Oh-oh, oh-oh-oh-oh-oh)
(Oh-oh, oh-oh-oh-oh-oh)
Chông gai, chông gai, chông gai
Chông gai, chông gai, chông gai

[Bridge: Hoàng Dũng, Đông Hùng, Hoàng Tôn, All]
Ngàn vì sao kia đang nhắc tên ta, in trên bầu trời bao la
Ngàn vì sao kia mang theo khát vọng đến nơi xa
Liệu ta sẽ để cho thời gian chôn vùi
Mặc cho tháng năm sẽ tàn phai mãi mãi?
Ngàn chông gai, một giấc mơ
Vượt ngàn chông gai

[Chorus: All]
Nếu như ngày mai chỉ còn lại
Giá băng và hoang vu tăm tối
Nói đi, liệu trong ta còn gì?
Khi giấc mơ lụi tàn
Mọi thứ đã muộn màng
Vượt ngàn chông gai
Tái sinh và không quay đầu lại
Bước đi và không còn sợ hãi
Tái sinh để thấy ta tồn tại
Không thể quay đầu lại
Ta sẽ không ngần ngại
Vượt ngàn chông gai

[Outro: All]
(Woah-oh, oh-oh-oh-oh-oh)
(Woah-oh, oh-oh-oh-oh-oh)
Vượt ngàn chông gai
(Woah-oh, oh-oh-oh-oh-oh)
(Woah-oh, oh-oh-oh-oh-oh)
Vượt ngàn chông gai
________________
​_ Unofficial Fan-made English Singable Adaptation by @vannelyse & @vickydoofdoof_


The flag is on my shoulder
Fire in my heart stays forever
Smashing all doubts with power
Every year, I do it bigger (Hey)
No dream is too big ever
Limits meant to be over
Treasure waits ahead, farther
So I stay awake past hour
Tearing up a hundred drafts
Just to sketch out my masterpiece
Sweat flows down like a stream
Turns out it''s the way to create new wonders
All these years, no one around
Now with brothers standing strong
Raise your hands up high, now let us...

Alone on my own, brave and fearless
Wonders around us, chances come in a blink
Painful is what i''m getting used to
Same for the dark side, chapter two just begins
And the sky is still endless just as ever, call me by fire
Our hearts are set aflame
Our hands pull up the sky
The dawn shines bright from here
All things will change as we pass by

We step through the new door
Through tempest and deep sea
Together soar the blue sky
Find the solar flame
We step through all borders
To the edge of the world
Where passion leads on

What if all that remains is
Frozen, eternal darkness
Say it, what lies within us
When dreams fade away
When it''s all too late
Call me by fire
Reborn, the past is behind
Walk on with our heads up high
Reborn to see we''re alive
Point of no return
Here I rise and burn
Call me by fire

Used to all hardship, let''s hurry up
The seeds that we once planted, sprout everywhere
If cannot express with words, use our limbs to harmonize
Invite a million folks, come to play
Yeah, you know Vietnamese, we trông ngầu
Wherever we go, keep our heads up
A bloodline warms up five continents
Out of smoke, fire and deepest wounds
Born to be invincible
Fear no outcome or lose true self

We step through the new door
Through tempest and deep sea
Together soar the blue sky
Find the solar flame
We step through all borders
To the edge of the world
Where passion leads on

What if all that remains is
Frozen, eternal darkness
Say it, what lies within us
When dreams fade away
When it''s all too late
Call me by fire
Reborn, the past is behind
Walk on and become fearless
Reborn to see we''re alive
Point of no return
Here I rise and burn
Call me by fire

Thousands of stars are writing our names on the endless sky
Thousands of stars send ambitions far away
Wonder if we let time bury us
As mem''ories will fade forevermore
Take all risks, one shared dream
Call me by fire

What if all that remains is
Frozen, eternal darkness
Say it, what lies within us
When dreams fade away
When it''s all too late
Call me by fire
Reborn, the past is behind
Walk on with our heads up high
Reborn to see we''re alive
Point of no return
Here I rise and burn
Call me by fire';
update public.performances set lyrics = '[Intro: Mew Amazing & Đại Nghĩa]
Ooh-ah
Huh, yah (Cha-cha-cha)
Let''s go (One, two, three, four)

[Verse 1: Đại Nghĩa & Mew Amazing]
Một nụ hồng, một nụ hồng tặng cho mắt nai
Em thơ ngây bước đi trên con đường về
Một nụ hồng, một nụ hồng tặng cho mắt nai
Trông xinh xinh, em thướt tha màu áo trắng tinh
Mới có hôm nào, em còn thơ ngây
Bước trên con đường quen thuộc tới trường
Thế nhưng bây giờ, em đã khôn lớn
Và đáng yêu, đáng yêu, đáng yêu

[Verse 2: Huỳnh Lập & Đại Nghĩa]
Từng nhịp, từng nhịp, từng nhịp theo bước chân
Em tung tăng hát ca trên con phố này
Để một người, một người ngồi mãi thẩn thờ
Và ngày ngày đợi chờ bóng em đi qua
Mới có hôm nào, em còn nơi đây
Thế nhưng bây giờ, em đã xa rồi
Vì sao lại để tôi một mình
Mãi ngồi nơi đây chờ bóng ai-ai-ai-ai?
(Hát lên nào)

[Chorus: Huỳnh Lập, Đại Nghĩa & Mew Amazing]
Mắt nai ơi, xin đừng đi nhé em
Mắt nai ơi, xin đừng xa cách tôi
Dù cho ngày tháng có đi qua
Có những phong ba
Tôi vẫn ngồi mãi nơi đây
Mắt nai ơi, xin đừng đi cha-cha
Hát vang lên oh-la-la-cha-cha
Nào ta cùng bước cha-cha-cha
Nào ta cùng hát cha-cha-cha
Cùng vui ngày tháng mộng mơ

[Verse 3: Mew Amazing, Đại Nghĩa & Huỳnh Lập]
Không có nghe cái gì hết á, giờ nói lại nà
Anh ấy hơn anh sao? Anh ấy tuy trông hơi cao cao
Nhưng văn anh ấy nghe hơi sao sao
Nghe hơi giống như chuông xe đạp *ting* *ting*
Em bé xinh như hoa, em khiến tim anh đi Rumba
Hay quá đôi ta cha-cha-cha
Cho anh ôm em luôn không thả
Cảm thấy muốn yêu anh, say yeah-yeah
Cảm thấy muốn yêu anh, say yeah-yeah
Oh, cảm thấy muốn bên anh, say yeah-yeah
Cảm thấy muốn bên anh, say yeah-yeah
Người vừa duyên và có tầm là có tâm và có tiền
Vừa ó đăm mà cũng hiền
Nàng có ưng thì hỏng phiền mà cho anh xin cái số điện thoại với cái địa chỉ VNeID, size quần, size áo, size chân, lông mi
Anh đưa em vào nhịp điệu ây cha-cha-cha

[Interlude: Đại Nghĩa]
Em xinh tươi như bông như hoa
Cho ai kia ngất ngây tâm hồn
Một ngày nhớ, một ngày mong
Đêm lại về thao thức bâng khuâng
Con tim ai khát khao đợi chờ
Trong cõi lòng ôm mối tương tư
Cô bé ơi, cô bé ơi, cô bé ơi là cô bé ơi
Cô bé ơi

[Bridge: Đại Nghĩa, Mew Amazing & Huỳnh Lập]
Lên là lên, là lên, là lên
Lên cái gì, là lên cái gì?
Lên cái gì, là lên tone (Hey)
Nghĩa, Lập, Mew
Mình cùng hát, cùng cha-cha

[Chorus: Đại Nghĩa, Mew Amazing & Huỳnh Lập]
Mắt nai ơi, xin đừng đi nhé em
Mắt nai ơi, xin đừng xa cách tôi
Dù cho ngày tháng có đi qua
Có những phong ba
Tôi vẫn ngồi mãi nơi đây
Mắt nai ơi, xin đừng đi cha-cha
Hát vang lên oh-la-la-cha-cha
Nào ta cùng bước cha-cha-cha
Nào ta cùng hát cha-cha-cha
Cùng vui ngày tháng mộng mơ

[Outro: Đại Nghĩa, Mew Amazing & Huỳnh Lập]
Đừng đi em nhé
Ô-la, ô-cha-cha-cha
Chờ anh theo với
Ô-la, ô-cha-cha-cha, cha-cha-cha' where slug = 'mat-nai-cha-cha-cha' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and lyrics = '[Intro: Mew Amazing & Đại Nghĩa]
Ooh-ah
Huh, yah (Cha-cha-cha)
Let''s go (One, two, three, four)

[Verse 1: Đại Nghĩa & Mew Amazing]
Một nụ hồng, một nụ hồng tặng cho mắt nai
Em thơ ngây bước đi trên con đường về
Một nụ hồng, một nụ hồng tặng cho mắt nai
Trông xinh xinh, em thướt tha màu áo trắng tinh
Mới có hôm nào, em còn thơ ngây
Bước trên con đường quen thuộc tới trường
Thế nhưng bây giờ, em đã khôn lớn
Và đáng yêu, đáng yêu, đáng yêu

[Verse 2: Huỳnh Lập & Đại Nghĩa]
Từng nhịp, từng nhịp, từng nhịp theo bước chân
Em tung tăng hát ca trên con phố này
Để một người, một người ngồi mãi thẩn thờ
Và ngày ngày đợi chờ bóng em đi qua
Mới có hôm nào, em còn nơi đây
Thế nhưng bây giờ, em đã xa rồi
Vì sao lại để tôi một mình
Mãi ngồi nơi đây chờ bóng ai-ai-ai-ai?
(Hát lên nào)

[Chorus: Huỳnh Lập, Đại Nghĩa & Mew Amazing]
Mắt nai ơi, xin đừng đi nhé em
Mắt nai ơi, xin đừng xa cách tôi
Dù cho ngày tháng có đi qua
Có những phong ba
Tôi vẫn ngồi mãi nơi đây
Mắt nai ơi, xin đừng đi cha-cha
Hát vang lên oh-la-la-cha-cha
Nào ta cùng bước cha-cha-cha
Nào ta cùng hát cha-cha-cha
Cùng vui ngày tháng mộng mơ

[Verse 3: Mew Amazing, Đại Nghĩa & Huỳnh Lập]
Không có nghe cái gì hết á, giờ nói lại nà
Anh ấy hơn anh sao? Anh ấy tuy trông hơi cao cao
Nhưng văn anh ấy nghe hơi sao sao
Nghe hơi giống như chuông xe đạp *ting* *ting*
Em bé xinh như hoa, em khiến tim anh đi Rumba
Hay quá đôi ta cha-cha-cha
Cho anh ôm em luôn không thả
Cảm thấy muốn yêu anh, say yeah-yeah
Cảm thấy muốn yêu anh, say yeah-yeah
Oh, cảm thấy muốn bên anh, say yeah-yeah
Cảm thấy muốn bên anh, say yeah-yeah
Người vừa duyên và có tầm là có tâm và có tiền
Vừa ó đăm mà cũng hiền
Nàng có ưng thì hỏng phiền mà cho anh xin cái số điện thoại với cái địa chỉ VNeID, size quần, size áo, size chân, lông mi
Anh đưa em vào nhịp điệu ây cha-cha-cha

[Interlude: Đại Nghĩa]
Em xinh tươi như bông như hoa
Cho ai kia ngất ngây tâm hồn
Một ngày nhớ, một ngày mong
Đêm lại về thao thức bâng khuâng
Con tim ai khát khao đợi chờ
Trong cõi lòng ôm mối tương tư
Cô bé ơi, cô bé ơi, cô bé ơi là cô bé ơi
Cô bé ơi

[Bridge: Đại Nghĩa, Mew Amazing & Huỳnh Lập]
Lên là lên, là lên, là lên
Lên cái gì, là lên cái gì?
Lên cái gì, là lên tone (Hey)
Nghĩa, Lập, Mew
Mình cùng hát, cùng cha-cha

[Chorus: Đại Nghĩa, Mew Amazing & Huỳnh Lập]
Mắt nai ơi, xin đừng đi nhé em
Mắt nai ơi, xin đừng xa cách tôi
Dù cho ngày tháng có đi qua
Có những phong ba
Tôi vẫn ngồi mãi nơi đây
Mắt nai ơi, xin đừng đi cha-cha
Hát vang lên oh-la-la-cha-cha
Nào ta cùng bước cha-cha-cha
Nào ta cùng hát cha-cha-cha
Cùng vui ngày tháng mộng mơ

[Outro: Đại Nghĩa, Mew Amazing & Huỳnh Lập]
Đừng đi em nhé
Ô-la, ô-cha-cha-cha
Chờ anh theo với
Ô-la, ô-cha-cha-cha, cha-cha-cha

Engsub by @lee_hazzy (Threads)

Ooh-ah
Huh, yah (Cha-cha-cha)
Let''s go (One, two, three, four)
One red rose, one sweet rose for my doe eyes
Who’s walking gently on the way back
One red rose, one fine rose for my doe eyes
Look pretty, she is slay in the white shirt
Just yesterday, you were still naive
Walking down the road to high school
But now you are already grown
And lovely, lovely, lovely
Every single footstep feels like beat
You’re dancing, singing lively in town
Make someone, someone just standing still
And all day wait for you to go by
Just yesterday, you were still here
But now you are so far away
Why do you leave me alone
And waiting for someone eyes
Let''s sing it
My doe eyes, please don’t go away
My doe eyes, please don’t walk away
Although the time does pass through
Have some troubles
I am still dreamy here
Oh my dear, please don’t go away
Sing out loud oh-la-la-cha-cha
And then we step cha-cha-cha
And then we sing cha-cha-cha
Let’s have fun in those dreamy days

Hey I don’t hear anything, so let’s repeat

He’s better than me? ok he looks pretty tall
But his flirting is so awkward
Those sound like the bell ringtone
My dear lovely rose, making my heart shake rumba
Pretty couple cha cha cha
Hugging and won’t let you far
Feeling wanna love me say yeah-yeah

Feeling wanna love me say yeah-yeah
Oh feeling wanna with me say yeah-yeah
Oh feeling wanna with me say yeah-yeah
Who is kind and refined are have mind and have dime
Also soft and so mild

If you like and don’t mind, so can I have your phone number with address on VNeID, all of the size to fit your style
I take you into rhyme cha cha cha
Your beauty look likes flower
Makes someone dwell in love
One day yearn, one day pine
Stay all night wander in mind
Whose heart desires for love
In the mind is all your line
Oh my dear

Let’s sing and cha cha

My doe eyes, please don’t go away
My doe eyes, please don’t walk away
Although the time does pass through
Have some troubles
I am still dreamy here
Oh my dear, please don’t go away
Sing out loud oh-la-la-cha-cha
And then we step cha-cha-cha
And then we sing cha-cha-cha
Let’s have fun in those dreamy days
Don’t go away
Oh-la, O-cha-cha-cha
Waiting for me
Oh-la, O-cha-cha-cha, cha-cha-cha';
update public.performances set lyrics = '[Người tốt nhất cho em]
Anh mang lời ca này tô đẹp cho đẹp cho đời
Đổi lấy những lạnh giá tiêu cực và đơn côi
Một tình yêu đẹp tươi thật vô vọng xa vời
Chẳng thể mở lòng vì quá nhiều điều gian dối
Mà sau những giọt mưa là ánh nắng trong lành
Chợt đem hết lòng yêu dù còn nhiều chông chênh
Rồi khi những khao khát hy vọng vỡ tan tành
Lại chỉ có mình em đặt niềm tin nơi anh
Khoảnh khắc mà em bước tới trong đời
Là anh đã biết rằng ta chẳng thể cách rời
Và trong lòng anh chỉ muốn nói đôi lời
Uh huh huh huh
Cùng anh bước qua bao ngày tăm tối là em
Cùng anh thiết tha những niềm vui mới là em
Cùng anh biết ơn từng ngày mình còn sống trên đời này
Vì còn tình yêu là mình còn hy vọng em ơi
Ngày em tới để xoa dịu tổn thương trong anh
Và mọi ước ao không thành day dứt trong anh
Những năm tháng ấy qua rồi ngàn hoa lá đã đâm chồi
Chỉ còn ta cùng mái nhà yên bình dẫn lối sống một đời ta thôi

[một đời]
Một đời cho ta
Một đời đi qua
Cùng nhau về sau
Dù giận hờn, buồn vui, phong ba, sóng gió
Hãy nở nụ cười mà em xứng đáng
Phần đời còn lại để anh lo toan
Muôn lối dẫn ta về chung một đời thênh thang' where slug = 'mot-doi-nguoi-tot-nhat-cho-em' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and lyrics = '[Người tốt nhất cho em]
Anh mang lời ca này tô đẹp cho đẹp cho đời
Đổi lấy những lạnh giá tiêu cực và đơn côi
Một tình yêu đẹp tươi thật vô vọng xa vời
Chẳng thể mở lòng vì quá nhiều điều gian dối
Mà sau những giọt mưa là ánh nắng trong lành
Chợt đem hết lòng yêu dù còn nhiều chông chênh
Rồi khi những khao khát hy vọng vỡ tan tành
Lại chỉ có mình em đặt niềm tin nơi anh
Khoảnh khắc mà em bước tới trong đời
Là anh đã biết rằng ta chẳng thể cách rời
Và trong lòng anh chỉ muốn nói đôi lời
Uh huh huh huh
Cùng anh bước qua bao ngày tăm tối là em
Cùng anh thiết tha những niềm vui mới là em
Cùng anh biết ơn từng ngày mình còn sống trên đời này
Vì còn tình yêu là mình còn hy vọng em ơi
Ngày em tới để xoa dịu tổn thương trong anh
Và mọi ước ao không thành day dứt trong anh
Những năm tháng ấy qua rồi ngàn hoa lá đã đâm chồi
Chỉ còn ta cùng mái nhà yên bình dẫn lối sống một đời ta thôi

[một đời]
Một đời cho ta
Một đời đi qua
Cùng nhau về sau
Dù giận hờn, buồn vui, phong ba, sóng gió
Hãy nở nụ cười mà em xứng đáng
Phần đời còn lại để anh lo toan
Muôn lối dẫn ta về chung một đời thênh thang


-Unofficial Fan-made English Singable Translation/Adaptation by @vannelyse

I paint this world with a graceful song
To bear all the cold, dark and lonely days
A pure and sweet love, yet hopeless and far
Barely open my heart through much deceit.
Yet after the rain is the pure sunshine
Fall deeply in love through uncertainty
Then when all the hopes and desires shatter
Only you are left holding trust in me

The day you walked into my life
I knew that we were never meant to part
And from my heart I just wanna say

To walk with me through the dark days, it''s you
To share with me all joys in life, it''s you
To be grateful with me, for each day we''re alive
Cuz when our love stays, we still have hope, my dear.
The day you came to ease the pain in me
And all unfulfilled dreams still haunt my mind
Hard times are gone at last, all flowers bloom with hope
Just the two of us with a peaceful home, living our lifetime

A life for us
A life we stay t''gether onward
Through the ups and downs, bitter and sweet
Wear the smile you deserve to have
The rest of your life is on me
All paths lead us to share a carefree life.';
update public.performances set lyrics = '[Verse]
Nếu có thế giới song song
rất muốn ghé thăm một vòng

Để xem là ở nơi đó mình có phải một cặp nữa không
nhiều khi đàn con cháu đống
nhiều khi đầu bạc răng long

Chẳng phải là như ở nơi này
chẳng có chi ngoài nhiều nhớ mong

[Pre-chorus]
Phải qua bao thế kỷ hằn thêm bao vết giày
thì mới lại tìm thấy mặn nồng ngày ấy

[Chorus]
Làm sao xuyên không đến với em nơi quá khứ
về nơi anh vẫn có em
Nơi đó chẳng ai yêu anh bằng em
Nơi đó người kia chưa đeo bám em
Hiện tại thế giới anh đã đổ nát
tựa nền văn minh cũ kỹ rã tan
chỉ vì thiếu em

Làm sao xuyên không đến với tương lai phía trước
Một nơi đôi khi chúng ta
đã trưởng thành hơn để giỏi thứ tha
Đủ trải nghiệm vượt qua bao xót xa
Dù em ở chiều không gian nào đấy
Thì anh vẫn sẽ trốn khỏi nơi này
để tìm em ngay

[Outro]
Whoa, oh
Biết sao xuyên không đến với tương lai phía trước
Một nơi đôi khi chúng ta
đã trưởng thành hơn để giỏi thứ tha

Đủ trải nghiệm vượt qua bao xót xa
Dù em ở chiều không gian nào đấy
Thì anh vẫn sẽ trốn khỏi nơi này
(để tìm em ngay)' where slug = 'neu-co-the-gioi-song-song' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-0') and lyrics = '[Verse]
Nếu có thế giới song song
rất muốn ghé thăm một vòng

Để xem là ở nơi đó mình có phải một cặp nữa không
nhiều khi đàn con cháu đống
nhiều khi đầu bạc răng long

Chẳng phải là như ở nơi này
chẳng có chi ngoài nhiều nhớ mong

[Pre-chorus]
Phải qua bao thế kỷ hằn thêm bao vết giày
thì mới lại tìm thấy mặn nồng ngày ấy

[Chorus]
Làm sao xuyên không đến với em nơi quá khứ
về nơi anh vẫn có em
Nơi đó chẳng ai yêu anh bằng em
Nơi đó người kia chưa đeo bám em
Hiện tại thế giới anh đã đổ nát
tựa nền văn minh cũ kỹ rã tan
chỉ vì thiếu em

Làm sao xuyên không đến với tương lai phía trước
Một nơi đôi khi chúng ta
đã trưởng thành hơn để giỏi thứ tha
Đủ trải nghiệm vượt qua bao xót xa
Dù em ở chiều không gian nào đấy
Thì anh vẫn sẽ trốn khỏi nơi này
để tìm em ngay

[Outro]
Whoa, oh
Biết sao xuyên không đến với tương lai phía trước
Một nơi đôi khi chúng ta
đã trưởng thành hơn để giỏi thứ tha

Đủ trải nghiệm vượt qua bao xót xa
Dù em ở chiều không gian nào đấy
Thì anh vẫn sẽ trốn khỏi nơi này
(để tìm em ngay)

- English Singable Adaptation/Translation by @vannelyse
[Verse]
If parallel worlds live, I long to visit once
To see if in that place, we still belong together.
Perhaps with our children, perhaps til death parts us.
Not like in this place, where nothing remains but deep longing

[Pre-Chorus]
Through many eras?
Left more deep traces
Only then to find that warmth again

[Chorus]
How to cross time and reach you in the past
To where i still had you
Where no one loves me like you do
Where that man has not pursued you.
Now my world has fallen to dust
Like an ancient realm collapsing
Cuz without you.

How to cross time to the future ahead
A place where maybe we have growned up and learned to forgive
With enough strength to rise above
Whichever dimension you''re in
I''ll still break away from this world, to find you now';
update public.performances set lyrics = '[Verse 1: K.O]
Có khi nào em bỗng thấy lạc lõng giữa đám đông?
Có khi nào sợ hãi thấy mình em giữa cơn giông?
Có khi nào là mãi mãi? Có nỗi sầu còn vương
Mỗi đêm dài lại thức giấc, bình minh sang vội vàng
Lặng nhìn quanh, đứng chơ vơ một mình
Màn đêm như vỡ tan
Lặng tìm quanh, đôi mắt ai vô hình
Tìm đâu xa quá xa

[Verse 2: 14 Casper & Đông Hùng]
Đã đến lúc định đoạt cái kết của ngươi
Ta sẽ tước đi hình hài và những phần người
Ta là định mệnh nên ngươi không thể tránh được bất hạnh có thật
Ngươi từ nay sẽ phải hoá thành quái vật mà thôi
Ngươi là ai mà cho rằng ta phải gánh chịu bất hạnh như vậy?
Khi định mệnh ập tới thì có là ai cũng sẽ phải nhận lấy
Không có chỗ cho đúng sai, ngươi chẳng thể cầu xin lại
Ta đến khi cần phải đến, định mệnh sẽ ập xuống bất kì ai
Định mệnh cứ đến không cần báo trước
Định mệnh đã đến làm sao tránh được?
Định mệnh của ngươi đã từng có tất
Định mệnh của ngươi giờ là quái vật

[Chorus: Đông Hùng & K.O]
Tôi chợt xa, hah
Tôi chợt xa, hah
Chợt xa hơi ấm trên môi
Tôi chợt quên hết
Tôi chợt quên hết
Chợt quên ký ức trong tôi
Em chợt xa, hah
Em chợt xa, hah
Và mang vỡ nát qua tôi
Em chợt quên hết
Em chợt quên hết
Chợt quên ký ức trong tôi

[Verse 3: 14 Casper & Đông Hùng]
Khi trời qua hừng đông, vạn vật cùng bừng sáng, nhân gian chờ mong
Là ngày mà hiệp sĩ ánh sáng trở về
Đồng đội lại cùng ta diệt ác trừ tà, oh-oh
Ngươi đừng quá ngạo nghễ, định mệnh của ta vốn dĩ là thế
Ta đâu làm sai? Ta đâu hại ai?
Mặc kệ đời ta dẫu cho có tan nát cũng thế thôi mà
Gươm trên tay ta chinh phạt hiểm ác tiếng bay xa
Sự thật là do ta đưa ra, quái vật là lũ chỉ biết dối trá
Xé dọc màn đêm trường, ta trả lại bình minh về cho cả thiên hạ
Có phủ hết lên một vạn lớp cát bụi thì ta vẫn thấy tia ánh sáng nhập nhoà
Phía trước ngươi chỉ còn lại vực thẳm mà thôi
Cứ bước đến vì định mệnh đã phơi bày rồi
Không ai có thể ngăn được lại, khi vó ngựa ta đã tới
Fight!

[Chorus: Đông Hùng & 14 Casper]
Tôi chợt xa
Chợt xa
Xa hơi ấm trên môi
Tôi chợt quên
Chợt quên hết
Quên ký ức trong tôi
Xa, hah
Xa hơi ấm trên môi
Quên hết
Quên ký ức trong tôi
Tôi chợt xa, hah
Tôi chợt xa, hah
Chợt xa hơi ấm trên môi
Em chợt quên hết
Chợt quên hết
Chợt quên ký ức trong tôi

[Outro: K.O]
Tôi chợt xa
Chợt xa
Xa hơi ấm trên môi
Em chợt quên hết
Quên hết
Quên ký ức trong tôi' where slug = 'xa' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and lyrics = '[Verse 1: K.O]
Có khi nào em bỗng thấy lạc lõng giữa đám đông?
Có khi nào sợ hãi thấy mình em giữa cơn giông?
Có khi nào là mãi mãi? Có nỗi sầu còn vương
Mỗi đêm dài lại thức giấc, bình minh sang vội vàng
Lặng nhìn quanh, đứng chơ vơ một mình
Màn đêm như vỡ tan
Lặng tìm quanh, đôi mắt ai vô hình
Tìm đâu xa quá xa

[Verse 2: 14 Casper & Đông Hùng]
Đã đến lúc định đoạt cái kết của ngươi
Ta sẽ tước đi hình hài và những phần người
Ta là định mệnh nên ngươi không thể tránh được bất hạnh có thật
Ngươi từ nay sẽ phải hoá thành quái vật mà thôi
Ngươi là ai mà cho rằng ta phải gánh chịu bất hạnh như vậy?
Khi định mệnh ập tới thì có là ai cũng sẽ phải nhận lấy
Không có chỗ cho đúng sai, ngươi chẳng thể cầu xin lại
Ta đến khi cần phải đến, định mệnh sẽ ập xuống bất kì ai
Định mệnh cứ đến không cần báo trước
Định mệnh đã đến làm sao tránh được?
Định mệnh của ngươi đã từng có tất
Định mệnh của ngươi giờ là quái vật

[Chorus: Đông Hùng & K.O]
Tôi chợt xa, hah
Tôi chợt xa, hah
Chợt xa hơi ấm trên môi
Tôi chợt quên hết
Tôi chợt quên hết
Chợt quên ký ức trong tôi
Em chợt xa, hah
Em chợt xa, hah
Và mang vỡ nát qua tôi
Em chợt quên hết
Em chợt quên hết
Chợt quên ký ức trong tôi

[Verse 3: 14 Casper & Đông Hùng]
Khi trời qua hừng đông, vạn vật cùng bừng sáng, nhân gian chờ mong
Là ngày mà hiệp sĩ ánh sáng trở về
Đồng đội lại cùng ta diệt ác trừ tà, oh-oh
Ngươi đừng quá ngạo nghễ, định mệnh của ta vốn dĩ là thế
Ta đâu làm sai? Ta đâu hại ai?
Mặc kệ đời ta dẫu cho có tan nát cũng thế thôi mà
Gươm trên tay ta chinh phạt hiểm ác tiếng bay xa
Sự thật là do ta đưa ra, quái vật là lũ chỉ biết dối trá
Xé dọc màn đêm trường, ta trả lại bình minh về cho cả thiên hạ
Có phủ hết lên một vạn lớp cát bụi thì ta vẫn thấy tia ánh sáng nhập nhoà
Phía trước ngươi chỉ còn lại vực thẳm mà thôi
Cứ bước đến vì định mệnh đã phơi bày rồi
Không ai có thể ngăn được lại, khi vó ngựa ta đã tới
Fight!

[Chorus: Đông Hùng & 14 Casper]
Tôi chợt xa
Chợt xa
Xa hơi ấm trên môi
Tôi chợt quên
Chợt quên hết
Quên ký ức trong tôi
Xa, hah
Xa hơi ấm trên môi
Quên hết
Quên ký ức trong tôi
Tôi chợt xa, hah
Tôi chợt xa, hah
Chợt xa hơi ấm trên môi
Em chợt quên hết
Chợt quên hết
Chợt quên ký ức trong tôi

[Outro: K.O]
Tôi chợt xa
Chợt xa
Xa hơi ấm trên môi
Em chợt quên hết
Quên hết
Quên ký ức trong tôi

- English Singable Adaptation/Translation by @vannelyse Vân Huỳnh & @rian09pcs

[Act 1] The Prince
I wonder if you just feel lost in the crowd
If i''m scared to see u face the storm alone
I wonder if sorrow remains forever
Sleepless through endless nights, dissolve in the dawn.
Still i stand
Alone in silence
Lost in shattered night
Look around
Searching unseen eyes
Where to search so far.

[Act 2] The Fate
Now the time has come to seal your fate.
I will strip your form and humanity.
I am Fate, you cannot flee the misery meant for thee.
From this day, you shall be no more than a beast.
_________
Who are you to judge that i must bear tragedy like this?
_________
When fate is sealed, all souls must yield no matter who you are.
No room for right or wrong.
No mercy for your plea.
I come when i''m meant to,
fate descends upon any soul.
Fate arrives with no warning call.
Fate is here, inevitable!
Fate once crowned you with everything.
Fate now marks you a beast to be.

[Act 3] The Beast
Swift I fade, hah
Far away, hah
Far off warmth on your lips
Swift I forget
Forget it all
Forgetting who I''ve been

Swift you fade, hah
Far away, hah
Left me a shattered soul
Swift you forget
Forget it all
Forget the past we shared

[Act 4] The Knight
As night turns to dawn.
The world bursts in light.
Mankind awaits.
It''s the day I - knight of light - return!
Comrades stand by me and fight the dark.

Don''t be arrogant.
My fate is set to be like this.
I did no wrong. I hurt no one
Let my life be, even at its worst, it''s all the same

Sword in my hand, vanquish malice, fame rings out
For i speak and shape the truth, monsters are born from their lies
Tearing through the darkness, i restore the dawn unto the world
Even under ten thousand layers of dust, i can still perceive my light
Ahead of you lies nothing but abyss
Walk on in, as your fate is yours to meet
No one can stop me at all, as my steed has arrived
Fight!

[Act 5] The Finale
Swift I fade.
Away.
Fade the warmth we shared.
Swift I forget.
Forget all.
Forget what we were.
Faaaaar, hahhhhh~
Far off warmth we shared.
Forgeeeeet~
Forget what we were.
Swift I fade, hah.
Far away, hah.
Far off warmth on your lips.
Swift you forget.
Forget it all.
Forget the past we had.
Swift i fade.
Away.
Fades the time we had.
Swift you forget.
Forget.
Forget who i am.';
update public.performances set lyrics = '🪭 Thanh Duy:
[Hò] Vó ngựa vỗ về nước non
(Fansub: Ah Ahhh Ahhh Ahhhh Ahhhh
Chứ vó ngựa chứ vó ngựa vỗ về nướccc áaa nonnnn)

😺 Mew Amazing:
[Rap] Nghe này
Bốn bề đông tây hai bên giao thoa
Muốn về thăm nơi xưa khi trao hoa
Có rồi! Vinh quang trong tay ta
Dát vàng quê hương bằng triệu ngọc ngà
Chiến mã xé gió anh lao muôn phương
Dẫu ngày mưa nắng không buông dây cương
Nhớ ngày cậu bé còn non chân đi
Cuối cùng anh ấy hôm nay vinh quy!

🐰 Jun Phạm:
Vó ngựa rung mặt đất ngàn cân
Đi tựa mây chiều theo phong vận
Quyết thành danh nhưng cũng phải thành nhân
Sức trai tráng thỏa chí tang bồng
Phi thật nhanh trời sắp hừng đông
Mau về ngay người ấy còn trông
Hey!
Vượt ngàn dặm từ xa
Về đây nghe hát bên dòng Hương giang

🪭 Thanh Duy:
Ngựa ô ý a ngựa ô (Fansub: Ngựa ô a í a ngựa ô)
Đang tắm dưới hồ bắt lên mà thắng
Tình tang nọn tang tính
Tính tang nọn tang tình
Thiếp theo chàng ý là về dinh
Thiếp theo chàng ý là về dinh

Nhà Vinh Quy Bái Tổ:
Bữa ni vinh quy bái tổ
Để anh vu quy đón cổ
Bữa ni vinh quy bái tổ
Để anh vu quy đón cổ

😺 Mew Amazing:
Công thì khéo thế này

🐰 Jun Phạm: (Chuẩn luôn!)

🪭 Thanh Duy:
Dung nhan thật mê say

🐰 Jun Phạm: (Hey)

😺 Mew Amazing:
Ngôn hành duyên dáng vậy

🐰 Jun Phạm: (Chả điêu)

🪭 Thanh Duy:
Hạnh đức người thẳng ngay

😺 Mew Amazing:
Úi xời!
Sao cứ say say
anh tao nhân mặc khách
Em cứ xoay xoay
đôi chân theo nhịp phách
Em chớ loay hoay
em luôn là đặc cách
Ta nói yêu em
tuôn ra vanh vách

🐰 Jun Phạm:
Trước đám đông xưng danh anh tài
Khiến các em tương tư đêm dài
Nói thế thôi anh không yêu sơ sài
Hứa với em anh sẽ yêu em hoài

😺 🪭 Mew Amazing + Thanh Duy:
Trước mắt anh 33 anh tài
Bất ngờ vì giọng anh đang ngân nga

🪭 Thanh Duy: (Ah Ahhhhhh)

Nhà Vinh Quy Bái Tổ:
Nguyện đồng vợ đồng chồng suốt kiếp
Kết duyên phu thê tát cạn biển đông
Nguyện ngày ngày dùi mài ý chí
Quyết mang thân trai đáp đền non sông

Nguyện đồng vợ đồng chồng suốt kiếp
Kết duyên phu thê tát cạn biển đông
Nguyện ngày ngày dùi mài ý chí
Quyết mang thân trai đáp đền non sông

Ngựa ô ý a ngựa ô (Fansub: Ngựa ô a í a ngựa ô)
Đang tắm dưới hồ bắt lên mà thắng
Tình tang nọn tang tính
Tính tang nọn tang tình
Thiếp theo chàng ý là về dinh
Thiếp theo chàng ý là về dinh

Bữa ni vinh quy bái tổ
Để anh vu quy đón cổ
Dinh lại về dinh
Bữa ni vinh quy bái tổ
Để anh vu quy đón cổ
DINH LẠI VỀ DINH' where slug = 'ly-ngua-o-hue' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-1') and lyrics = '🪭 Thanh Duy:
[Hò] Vó ngựa vỗ về nước non
(Fansub: Ah Ahhh Ahhh Ahhhh Ahhhh
Chứ vó ngựa chứ vó ngựa vỗ về nướccc áaa nonnnn)

😺 Mew Amazing:
[Rap] Nghe này
Bốn bề đông tây hai bên giao thoa
Muốn về thăm nơi xưa khi trao hoa
Có rồi! Vinh quang trong tay ta
Dát vàng quê hương bằng triệu ngọc ngà
Chiến mã xé gió anh lao muôn phương
Dẫu ngày mưa nắng không buông dây cương
Nhớ ngày cậu bé còn non chân đi
Cuối cùng anh ấy hôm nay vinh quy!

🐰 Jun Phạm:
Vó ngựa rung mặt đất ngàn cân
Đi tựa mây chiều theo phong vận
Quyết thành danh nhưng cũng phải thành nhân
Sức trai tráng thỏa chí tang bồng
Phi thật nhanh trời sắp hừng đông
Mau về ngay người ấy còn trông
Hey!
Vượt ngàn dặm từ xa
Về đây nghe hát bên dòng Hương giang

🪭 Thanh Duy:
Ngựa ô ý a ngựa ô (Fansub: Ngựa ô a í a ngựa ô)
Đang tắm dưới hồ bắt lên mà thắng
Tình tang nọn tang tính
Tính tang nọn tang tình
Thiếp theo chàng ý là về dinh
Thiếp theo chàng ý là về dinh

Nhà Vinh Quy Bái Tổ:
Bữa ni vinh quy bái tổ
Để anh vu quy đón cổ
Bữa ni vinh quy bái tổ
Để anh vu quy đón cổ

😺 Mew Amazing:
Công thì khéo thế này

🐰 Jun Phạm: (Chuẩn luôn!)

🪭 Thanh Duy:
Dung nhan thật mê say

🐰 Jun Phạm: (Hey)

😺 Mew Amazing:
Ngôn hành duyên dáng vậy

🐰 Jun Phạm: (Chả điêu)

🪭 Thanh Duy:
Hạnh đức người thẳng ngay

😺 Mew Amazing:
Úi xời!
Sao cứ say say
anh tao nhân mặc khách
Em cứ xoay xoay
đôi chân theo nhịp phách
Em chớ loay hoay
em luôn là đặc cách
Ta nói yêu em
tuôn ra vanh vách

🐰 Jun Phạm:
Trước đám đông xưng danh anh tài
Khiến các em tương tư đêm dài
Nói thế thôi anh không yêu sơ sài
Hứa với em anh sẽ yêu em hoài

😺 🪭 Mew Amazing + Thanh Duy:
Trước mắt anh 33 anh tài
Bất ngờ vì giọng anh đang ngân nga

🪭 Thanh Duy: (Ah Ahhhhhh)

Nhà Vinh Quy Bái Tổ:
Nguyện đồng vợ đồng chồng suốt kiếp
Kết duyên phu thê tát cạn biển đông
Nguyện ngày ngày dùi mài ý chí
Quyết mang thân trai đáp đền non sông

Nguyện đồng vợ đồng chồng suốt kiếp
Kết duyên phu thê tát cạn biển đông
Nguyện ngày ngày dùi mài ý chí
Quyết mang thân trai đáp đền non sông

Ngựa ô ý a ngựa ô (Fansub: Ngựa ô a í a ngựa ô)
Đang tắm dưới hồ bắt lên mà thắng
Tình tang nọn tang tính
Tính tang nọn tang tình
Thiếp theo chàng ý là về dinh
Thiếp theo chàng ý là về dinh

Bữa ni vinh quy bái tổ
Để anh vu quy đón cổ
Dinh lại về dinh
Bữa ni vinh quy bái tổ
Để anh vu quy đón cổ
DINH LẠI VỀ DINH

The glorious homecoming of the Dark Horses (Lý Ngựa Ô Huế bản Tiếng Anh)
English translation credit: @miotieser172,
Mew Amazing,
Thanh Duy
Support: @vickydoofdoof
@vannalyse
@sheepwearingsweaters
@hoadangsontrang
Cùng ngôi nhà Echoes và tập thể Gai con

Act 1: The Nation
Ah
The horse hooves
The horse hooves embrace homeland

Act 2: The Man
Listen,
From East to West, lands all united
Wanna be back to where we vowed
Here! Victory is in my hand
Honor our land by mil of gems
Ride for glory on my warhorse
Go through the dark holding the reins
Back when my steps were young, naive
Finally now I am here to shine

Act 3: The Man’s will
Thousand-fold, hooves shake the land
Noble grace riding the sky
Seek glory, don’t forget virtue
Vigor strives for legacy
Sun’s rising I have to go,
Let’s hurry, my darling waits
Hey, across endless miles
By Hương River we raise our song

Act 4: The pre-wedding in the horse narrative
Black horse ~ í a (e i) Black Horse
Bathe in the pond, then take up to ride
Tình tang nọn tang tính
Tính tang nọn tang tình
I follow you to our palace
I follow you to our palace
Return home with honor
Let’s lead you to our home
Honor our ancestors
Let’s lead you to our home

Act 4: The woman’s quality
So skillful, your craft
Beautiful, your glow
Words are full of grace
Woman of virtue
Oh my, how tipsy is this lovely poet
Your heel keeps spinning in my head
No need to shy, you are my best
That “I love you”, oh, I can’t say less.

Act 5: The Man’s willingness
I am The Man people honored
Make you all do miss me more
But that’s it, my love is pure
Promised I always love you
Right now thirty-three men are like-
So surprised my voice starts humming
Ah-ee-ah-ee-ah-ee-ah-ee-ah-ee-ah, hah

Act 6: The couple’s oath
Forever we’re side by side
Hand in hand no ocean’s too wide
From our heart we’ll steel our will
To serve the land that had raised us
Forever we’re side by side
Hand in hand no mountain’s too high
From our heart we’ll steel our will
To serve the land that had raised us

Act 7: The wedding
Dark horse ~ í a (e i) Dark Horse
Bathe in the pond, then take up to ride
Tình tang nọn tang tính
Tính tang nọn tang tình
I follow you, we get married
We get married. Happy ending!
Return home with honor
Let’s lead you to our home (Now we are home)
Honor our ancestors
Let’s lead you to our home
Now we are home!';
update public.performances set lyrics = 'Em đã cất bước quay mặt đi vội vàng
Chuyện hôm qua khiến cho lòng ta ngỡ ngàng
Giữa căn phòng im tiếng người
Ngoài kia gió gào mưa vẫn rơi
Mong em sẽ thứ tha lời nói vô tình
Giờ đây giữa trái tim còn in bóng hình
Có em kề bên nói cười
Người là ánh sáng của đời tôi

Khi em đã bước đi chẳng quay trở về
Nghe như trong lòng anh băng giá tái tê
Anh mới hay rằng trái tim đã hiến dâng người
Đời anh vô nghĩa khi lìa xa người ơi
Cơn giông tố nhỏ nhoi rồi sẽ phai tàn
Xin bao dung để tình yêu mãi chứa chan
Cõi thiên đường sẽ hoang tàn nếu vắng em
Ngàn trăng sao nhớ em đêm đêm
La-da-da-di-da
La-da-da-di-da
La-da-da-di-da-da-da-da-da-da

Anh gửi tâm sự qua trời cao xuống nới em ngồi
Mang bình minh này thay nụ hôn sưởi ấm đơn côi
Chỉ cần dù một khắc khi ngước nhìn trời em thấy vui
Một chút ánh sáng nhỏ nhoi sẽ thắp trong màn đêm anh lẻ loi
Người hỡi

Khi em đã bước đi chẳng quay trở về

(Hỡi)
Nghe như trong lòng anh băng giá tái tê
Anh mới hay rằng trái tim đã hiến dâng người
Đời anh vô nghĩa khi lìa xa người ơi
Cơn giông tố nhỏ nhoi rồi sẽ phai tàn
Xin bao dung để tình yêu mãi chứa chan
Cõi thiên đường sẽ hoang tàn nếu vắng em
Ngàn trăng sao nhớ em đêm đêm

Từng đêm anh thức, trong màn mưa rơi ngoài hiên
Bao nhiêu tổn thương mình giữ trong lòng riêng
Có những lúc muốn đi thật xa khỏi nơi này
Nhưng trái tim kéo anh quay về đây (Mình từng cãi vã)
Làm đau nhau rất nhiều (Nhưng sau tất cả)
Và anh vẫn không muốn mất điều mà hai đứa đã xây
Bằng ánh sáng và bóng tối
Dù tình yêu đau anh vẫn muốn bên em mà thôi
I′m tired of pretending that the damage ain''t deep
Some nights I lose myself, some nights I can′t sleep
If our love is a fire then we''re walking through flames
Holding on together while we breaking through the pain

Khi em đã bước đi chẳng quay trở về
Nghe như trong lòng anh băng giá tái tê
Anh mới hay rằng trái tim đã hiến dâng người
Đời anh vô nghĩa khi lìa xa người ơi
Cơn giông tố nhỏ nhoi rồi sẽ phai tàn

(Ơi)
Xin bao dung để tình yêu mãi chứa chan

(Huh-oh)
Cõi thiên đường sẽ hoang tàn nếu vắng em

(Got to be love, got to be love)
Ngàn trăng sao nhớ em đêm đêm
Ngàn trăng sao nhớ em' where slug = 'anh-sang-cua-doi-toi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and lyrics = 'Em đã cất bước quay mặt đi vội vàng
Chuyện hôm qua khiến cho lòng ta ngỡ ngàng
Giữa căn phòng im tiếng người
Ngoài kia gió gào mưa vẫn rơi
Mong em sẽ thứ tha lời nói vô tình
Giờ đây giữa trái tim còn in bóng hình
Có em kề bên nói cười
Người là ánh sáng của đời tôi

Khi em đã bước đi chẳng quay trở về
Nghe như trong lòng anh băng giá tái tê
Anh mới hay rằng trái tim đã hiến dâng người
Đời anh vô nghĩa khi lìa xa người ơi
Cơn giông tố nhỏ nhoi rồi sẽ phai tàn
Xin bao dung để tình yêu mãi chứa chan
Cõi thiên đường sẽ hoang tàn nếu vắng em
Ngàn trăng sao nhớ em đêm đêm
La-da-da-di-da
La-da-da-di-da
La-da-da-di-da-da-da-da-da-da

Anh gửi tâm sự qua trời cao xuống nới em ngồi
Mang bình minh này thay nụ hôn sưởi ấm đơn côi
Chỉ cần dù một khắc khi ngước nhìn trời em thấy vui
Một chút ánh sáng nhỏ nhoi sẽ thắp trong màn đêm anh lẻ loi
Người hỡi

Khi em đã bước đi chẳng quay trở về

(Hỡi)
Nghe như trong lòng anh băng giá tái tê
Anh mới hay rằng trái tim đã hiến dâng người
Đời anh vô nghĩa khi lìa xa người ơi
Cơn giông tố nhỏ nhoi rồi sẽ phai tàn
Xin bao dung để tình yêu mãi chứa chan
Cõi thiên đường sẽ hoang tàn nếu vắng em
Ngàn trăng sao nhớ em đêm đêm

Từng đêm anh thức, trong màn mưa rơi ngoài hiên
Bao nhiêu tổn thương mình giữ trong lòng riêng
Có những lúc muốn đi thật xa khỏi nơi này
Nhưng trái tim kéo anh quay về đây (Mình từng cãi vã)
Làm đau nhau rất nhiều (Nhưng sau tất cả)
Và anh vẫn không muốn mất điều mà hai đứa đã xây
Bằng ánh sáng và bóng tối
Dù tình yêu đau anh vẫn muốn bên em mà thôi
I′m tired of pretending that the damage ain''t deep
Some nights I lose myself, some nights I can′t sleep
If our love is a fire then we''re walking through flames
Holding on together while we breaking through the pain

Khi em đã bước đi chẳng quay trở về
Nghe như trong lòng anh băng giá tái tê
Anh mới hay rằng trái tim đã hiến dâng người
Đời anh vô nghĩa khi lìa xa người ơi
Cơn giông tố nhỏ nhoi rồi sẽ phai tàn

(Ơi)
Xin bao dung để tình yêu mãi chứa chan

(Huh-oh)
Cõi thiên đường sẽ hoang tàn nếu vắng em

(Got to be love, got to be love)
Ngàn trăng sao nhớ em đêm đêm
Ngàn trăng sao nhớ em
______________
Ánh sáng của đời tôi - The light of my life
-Unofficial Fan-made English Singable Translation/Adaptation by @vannelyse

You just turned and walked away in haste.
Things gone by have left me in a daze
In a room with silence
Outside wind howls, rain still falls
Hope you will forgive my heartless words
Now my heart still has your traces left
That you were by my side
You are the light of my life

When you moved on and never returned
Feels like I''m frozen from heart to soul
I realize my heart was devoted to you
Life is nothing without you my dear.
All kind of storm will fade with the time
Be merciful for our love blooming
Heaven will fall to dust without you
Thousand stars miss you always

Whisper my thought through the sky to where you sit
Bring this dawn as a kiss to warm your cold heart
Even just a blink looking up, you''ll feel the joy
A tiny spark of light will brighten up my lonely night
My dear

When you moved on and never returned
Feels like I''m frozen from heart to soul
I realize my heart was devoted to you
Life is nothing without you my dear.
All kind of storm will fade with the time
Be merciful for our love blooming
Heaven will fall to dust without you
Thousand stars miss you always

I wake through nights
Watching the rain outside
I keep all the pain for my own self
Sometimes i just wanna run far away
But my heart pulls me back right here
Times we argued
Caused so much more pain
But after all
I still don''t wanna lose what we''ve ever built
With both the light and dark
Even love hurts, i still wanna be with you.
I''m tired of pretending that the damage ain''t deep.
Some nights i lose myself, some nights i can''t sleep.
If our love is a fire then we''re walking through flames
Holding on together while we''re breaking through the pain

When you moved on and never returned
Feels like I''m frozen from heart to soul
I realize my heart was devoted to you
Life is nothing without you my dear.
All kind of storm will fade with the time
Be merciful for our love blooming
Heaven will fall to dust without you
Thousand stars miss you always
Thousand stars miss you';
update public.performances set lyrics = '[Intro: Đông Hùng, It''s CHARLES]

Welcome home, sadness
I don''t wanna be alone anymore
I don''t wanna be alone anymore
I don''t wanna be sad anymore
I don''t wanna be alone anymore

[Verse 1: Đông Hùng, Tùng Mint, Mew Amazing, It''s CHARLES]

Chẳng nhận ra đôi bàn tay, cảm xúc chợt tan nào hay
Những lúc giật mình hét lên vài lần rồi thôi
Nhìn thời gian trôi vậy thôi, sợ nhớ những khi đầu môi
Đến lúc dừng lại xé những ngọt ngào làm đôi
Dù là hàng vạn lời thở than, dù là hàng triệu dòng ngổn ngang
Cũng chẳng bày tỏ ra được, bởi em bận chìm đắm trong vết thương
Dù là hàng vạn lời hỏi han, dù là hàng triệu lời ủi an
Cũng chẳng bằng một người, nói "anh xin lỗi, anh đã biết sai rồi"
Nói "anh xin lỗi, anh đã biết sai rồi"

[Chorus: Đông Hùng & All]

Buồn không nói, chẳng một ai biết
Buồn em giấu vào góc em riêng
Buồn len lỏi lấp đầy tâm trí, oà khóc như điên
Một hôm chẳng thấy buồn lui tới
Buồn đi đâu chẳng ghé sang chơi
Buồn đến nỗi nỗi buồn ơi xin đừng bỏ rơi tôi

[Refrain: All]

Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn

[Verse 2: Tùng Mint, It''s CHARLES, Mew Amazing & Đông Hùng]

Có nỗi buồn gặp gió, kể nó bắt đầu từ đâu?
Buồn bắt đầu từ những cảm xúc đôi lúc không thể thành câu
Giữa một triệu content hạnh phúc, ai là người dám khoe nỗi sầu?
Giữa muôn hình hài cảm xúc, sao nụ cười phải luôn dẫn đầu?
Ayo anh Charles đây, chúc câu lạc bộ những người suy suy
Cứ sống cảm xúc, ay
Buồn thì cũng có lúc cần tự do
Esta pena que loco, lloro solo que loco
Tại sao ta cần phải cố, tại sao phải cố
Giấu nước mắt vào làm chi?
Anh van xin em đừng thế mà
Cứ trút hết khỏi người đi
Cho cơn đau được ngắm thế gian
Nắm lấy nỗi buồn đang bơ vơ
Mời vào vòng tay thơ, để lòng mình nguyên sơ, tỉnh dậy khỏi cơn mơ
Dù rằng là dẫu cho anh mạnh mẽ
Anh không lùi bước, anh đây "anh tài"
Cũng có đôi ba lần thấy cô đơn chạm đáy, đôi khi bi hài
Một phút đông vui rồi chớp mắt xong lại thấy ta không còn ai
Còn nỗi buồn để làm bạn thôi

[Chorus: All]

Buồn không nói, chẳng một ai biết
Buồn em giấu vào góc em riêng
Buồn len lỏi lấp đầy tâm trí, oà khóc như điên
Một hôm chẳng thấy buồn lui tới
Buồn đi đâu chẳng ghé sang chơi
Buồn đến nỗi nỗi buồn ơi xin đừng bỏ rơi tôi

[Bridge: Đông Hùng, Mew Amazing, It''s CHARLES & Tùng Mint]

Anh mở khoá căn phòng trong tim
Để buồn theo bước chân anh tìm
Tìm một lối thoát cho những đêm mênh mông
Không còn ôm chặt ký ức
Hoá ra bấy lâu mình đã lướt qua nhau
Buồn lặng im đợi chờ nơi góc tối
Hẹn buồn rong chơi cùng anh như chưa cách xa

[Refrain: All]

Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn

[Outro: Mew Amazing & All]

Nếu đang -
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn' where slug = 'moi-buon-sang-choi' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and lyrics = '[Intro: Đông Hùng, It''s CHARLES]

Welcome home, sadness
I don''t wanna be alone anymore
I don''t wanna be alone anymore
I don''t wanna be sad anymore
I don''t wanna be alone anymore

[Verse 1: Đông Hùng, Tùng Mint, Mew Amazing, It''s CHARLES]

Chẳng nhận ra đôi bàn tay, cảm xúc chợt tan nào hay
Những lúc giật mình hét lên vài lần rồi thôi
Nhìn thời gian trôi vậy thôi, sợ nhớ những khi đầu môi
Đến lúc dừng lại xé những ngọt ngào làm đôi
Dù là hàng vạn lời thở than, dù là hàng triệu dòng ngổn ngang
Cũng chẳng bày tỏ ra được, bởi em bận chìm đắm trong vết thương
Dù là hàng vạn lời hỏi han, dù là hàng triệu lời ủi an
Cũng chẳng bằng một người, nói "anh xin lỗi, anh đã biết sai rồi"
Nói "anh xin lỗi, anh đã biết sai rồi"

[Chorus: Đông Hùng & All]

Buồn không nói, chẳng một ai biết
Buồn em giấu vào góc em riêng
Buồn len lỏi lấp đầy tâm trí, oà khóc như điên
Một hôm chẳng thấy buồn lui tới
Buồn đi đâu chẳng ghé sang chơi
Buồn đến nỗi nỗi buồn ơi xin đừng bỏ rơi tôi

[Refrain: All]

Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn

[Verse 2: Tùng Mint, It''s CHARLES, Mew Amazing & Đông Hùng]

Có nỗi buồn gặp gió, kể nó bắt đầu từ đâu?
Buồn bắt đầu từ những cảm xúc đôi lúc không thể thành câu
Giữa một triệu content hạnh phúc, ai là người dám khoe nỗi sầu?
Giữa muôn hình hài cảm xúc, sao nụ cười phải luôn dẫn đầu?
Ayo anh Charles đây, chúc câu lạc bộ những người suy suy
Cứ sống cảm xúc, ay
Buồn thì cũng có lúc cần tự do
Esta pena que loco, lloro solo que loco
Tại sao ta cần phải cố, tại sao phải cố
Giấu nước mắt vào làm chi?
Anh van xin em đừng thế mà
Cứ trút hết khỏi người đi
Cho cơn đau được ngắm thế gian
Nắm lấy nỗi buồn đang bơ vơ
Mời vào vòng tay thơ, để lòng mình nguyên sơ, tỉnh dậy khỏi cơn mơ
Dù rằng là dẫu cho anh mạnh mẽ
Anh không lùi bước, anh đây "anh tài"
Cũng có đôi ba lần thấy cô đơn chạm đáy, đôi khi bi hài
Một phút đông vui rồi chớp mắt xong lại thấy ta không còn ai
Còn nỗi buồn để làm bạn thôi

[Chorus: All]

Buồn không nói, chẳng một ai biết
Buồn em giấu vào góc em riêng
Buồn len lỏi lấp đầy tâm trí, oà khóc như điên
Một hôm chẳng thấy buồn lui tới
Buồn đi đâu chẳng ghé sang chơi
Buồn đến nỗi nỗi buồn ơi xin đừng bỏ rơi tôi

[Bridge: Đông Hùng, Mew Amazing, It''s CHARLES & Tùng Mint]

Anh mở khoá căn phòng trong tim
Để buồn theo bước chân anh tìm
Tìm một lối thoát cho những đêm mênh mông
Không còn ôm chặt ký ức
Hoá ra bấy lâu mình đã lướt qua nhau
Buồn lặng im đợi chờ nơi góc tối
Hẹn buồn rong chơi cùng anh như chưa cách xa

[Refrain: All]

Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn

[Outro: Mew Amazing & All]

Nếu đang -
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Buồn thì vào đây chơi (chơi!)
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn
Úm ba buồn ba la buồn ba la buồn
Úm ba la mong cho em mau vơi đi cơn buồn

Title: Sadness! Come and play!

Intro:
Welcome home, sadness
I don''t wanna be alone anymore
I don''t wanna be alone anymore
I don''t wanna be sad anymore
I don''t wanna be alone anymore

[Verse 1: Stagnancy]
Can’t recognize those hands? Emotions slipped away
When startled, I scream a few times then stop
Watching time passing by, scared to recall those kisses
It’s time to end and tear this love in half
Even with ten thousand sighs, even with a million doubts
One word can not escape, cuz I’ve been in pain for so long
Even I have many cares, even I have many calms
They are all not as same as “I’m sorry, now I know my fault.”
That “I’m sorry, now I know my fault”
—---
[Chorus: Missing]
Blue in my own world I hide
Keep hiding my own sorrows
Sorrows keep filling my mind, cry my heart out
One day sorrows don’t come by
Sadness stops coming for me
Please, sorrows, I beg you, please don’t leave me here

[Refrain: Incantation]
(Abra-ca-blue, bra-ca-blue, bra-ca-blue
Abra-ca-blue, hope you wipe away your blues)
(Abra-ca-blue, bra-ca-blue, bra-ca-blue
Abra-ca-blue, hope you wipe away your blues)

(Abra-ca-blue, bra-ca-blue, bra-ca-blue
Abra-ca-blue, hope you wipe away your blues)
(Abra-ca-blue, bra-ca-blue, bra-ca-blue
Abra-ca-blue, hope you wipe away your blues)

—-----
[Verse 2: Origins]
Sorrow meets the wind, but where does sorrow begin?
Sorrow comes from what we are unable to tell the truth
From a million yellow blocks, who will dare to paint their blue?
Among many feelings, why is joy always leader?

Ayo Charles’s here, hope our emotions live freely
Just be emo, ey
Blue is sometimes needed to be painted
Esta pena que loco, lloro solo que loco
(This sorrow is so crazy, I’m crying alone, how crazy)
Why do we keep trying, keep trying
—------
Why keep hiding the tears?
Please don’t hold it, my darling
Just express how you feel
Let the blue paint all the sky
Hold your sorrow lost and lone
Embrace our sorrow,
keep our soul as pure,
wake up from our dream

Even if I’m strong, I’m brave.
I don’t give up; I have power
Sometimes I’m at bottom, oh hi myself, how bittersweet
Head’s full of joy, then turn around, oh where is everyone?
Only sadness to be friend
—-----
[Chorus: Embrace]
Blue in my own world I hide
Keep hiding my own sorrows
Sorrows keep filling my mind, cry my heart out
One day sorrows don’t come by
Sadness stop coming for me
Please, sorrows, I beg you, please don’t leave me here

[Bridge: Solitude]
I open my heart for blue
Welcome it to my own journey
Find a way for endless nights and dreams
No more holding my core
It has turned out, we have glided out
Oh, sorrow’s still here for me
Sorrow, let’s play and never far apart?
—--------
[Refrain: Incantation]
(Abra-ca-blue, bra-ca-blue, bra-ca-blue
Abra-ca-blue, hope you wipe away your blues)
(Abra-ca-blue, bra-ca-blue, bra-ca-blue
Abra-ca-blue, hope you wipe away your blues)

(Abra-ca-blue, bra-ca-blue, bra-ca-blue
Abra-ca-blue, hope you wipe away your blues)
(Abra-ca-blue, bra-ca-blue, bra-ca-blue
Abra-ca-blue, hope you wipe away your blues)


[Outro: Invitation]
If you’re-
(If you’re sad, come here! (hey)
If you''re sad, come here!)
(If you’re sad, come here! (hey)
If you''re sad, come here!)

(If you’re sad, come here! (hey)
If you''re sad, come here!)
(If you’re sad, come here! (hey)
If you''re sad, come here!)

Abra-ca-blue, bra-ca-blue, bra-ca-blue
Abra-ca-blue, hope you wipe away your blues

Abra-ca-blue, bra-ca-blue, bra-ca-blue
Abra-ca-blue, hope you wipe away your blues

—--
Credit: @miotieser172
Support: @lillinhyi
               @vannalyse
        @vickydoofdoof';
update public.performances set lyrics = '[Verse 1: Thơm (Da LAB), Lê Xuân Tiền]

Nói đi em, đã quên anh
Để anh biết rằng em sẽ quên
Để anh biết tình yêu đã qua
Hỡi cô đơn, đã bao đêm
Ở bên những kỷ niệm
Em đã bỏ lại nơi đây
Cùng tình yêu anh

Chorus: [Hoàng Tôn, Thỏ (Da LAB)]

Người yêu em hỡi
Giờ này em có biết anh nơi phương trời
Tìm tình yêu đã lỡ bên nhau hôm nào
Để rồi những đắm say chỉ là những phút giây qua
Lời yêu em nói
Và lời em đã hứa bên anh thật lâu
Giờ chỉ nghe thấy tiếng lá rơi bên thềm
Tiếng bước chân êm đềm đã đi xa thật xa
Người về nơi đâu?

[Verse 2: Thơm (Da LAB), Thỏ (Da LAB) & Hoàng Tôn]

Lại thế nữa rồi, tựa kiếp luân hồi
Anh cứ mơ đi và mơ lại
Em đến bên anh, ta ghì lấy nhau
Đốt cháy bóng tối bên trong mình
Khi đôi tay ta đan vào nhau
Môi em mang anh tan vào hố sâu
Tỉnh giấc anh lại thấy anh lẻ loi nơi miền u sầu
Một nỗi đau chẳng bao giờ kết thúc
Anh chẳng biết đến khi nào
Tình yêu mở lối cho anh đi vào
Để anh có thể thôi tìm kiếm em
Trong những giấc mơ dài mỗi đêm, em

[Chorus: Lê Xuân Tiền & Hoàng Tôn]

Người yêu em hỡi
Giờ này em có biết anh nơi phương trời
Tìm tình yêu đã lỡ bên nhau hôm nào
Để rồi những đắm say chỉ là những phút giây qua
Lời yêu em nói
Và lời em đã hứa bên anh thật lâu
Giờ chỉ nghe thấy tiếng lá rơi bên thềm
Tiếng bước chân êm đềm đã đi xa thật xa
Người về nơi đâu?

[Bridge: Thơm (Da LAB) & Hoàng Tôn]

Chẳng cần em đến với anh
Chỉ cần anh thấy bóng em là dấu yêu, woah
Vì lời em đã lãng quên để giờ sao đi mãi?

[Chorus: Thỏ (Da LAB), Lê Xuân Tiền, Hoàng Tôn & Thơm (Da LAB)]

Người yêu em hỡi
Giờ này em có biết anh nơi phương trời
Tìm tình yêu đã lỡ bên nhau hôm nào
Để rồi những đắm say chỉ là những phút giây qua
Lời yêu em nói
Và lời em đã hứa bên anh thật lâu
Giờ chỉ nghe thấy tiếng lá rơi bên thềm
Tiếng bước chân êm đềm đã đi xa thật xa
Người về nơi đâu?' where slug = 'nguoi-ve-noi-dau' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and lyrics = '[Verse 1: Thơm (Da LAB), Lê Xuân Tiền]

Nói đi em, đã quên anh
Để anh biết rằng em sẽ quên
Để anh biết tình yêu đã qua
Hỡi cô đơn, đã bao đêm
Ở bên những kỷ niệm
Em đã bỏ lại nơi đây
Cùng tình yêu anh

Chorus: [Hoàng Tôn, Thỏ (Da LAB)]

Người yêu em hỡi
Giờ này em có biết anh nơi phương trời
Tìm tình yêu đã lỡ bên nhau hôm nào
Để rồi những đắm say chỉ là những phút giây qua
Lời yêu em nói
Và lời em đã hứa bên anh thật lâu
Giờ chỉ nghe thấy tiếng lá rơi bên thềm
Tiếng bước chân êm đềm đã đi xa thật xa
Người về nơi đâu?

[Verse 2: Thơm (Da LAB), Thỏ (Da LAB) & Hoàng Tôn]

Lại thế nữa rồi, tựa kiếp luân hồi
Anh cứ mơ đi và mơ lại
Em đến bên anh, ta ghì lấy nhau
Đốt cháy bóng tối bên trong mình
Khi đôi tay ta đan vào nhau
Môi em mang anh tan vào hố sâu
Tỉnh giấc anh lại thấy anh lẻ loi nơi miền u sầu
Một nỗi đau chẳng bao giờ kết thúc
Anh chẳng biết đến khi nào
Tình yêu mở lối cho anh đi vào
Để anh có thể thôi tìm kiếm em
Trong những giấc mơ dài mỗi đêm, em

[Chorus: Lê Xuân Tiền & Hoàng Tôn]

Người yêu em hỡi
Giờ này em có biết anh nơi phương trời
Tìm tình yêu đã lỡ bên nhau hôm nào
Để rồi những đắm say chỉ là những phút giây qua
Lời yêu em nói
Và lời em đã hứa bên anh thật lâu
Giờ chỉ nghe thấy tiếng lá rơi bên thềm
Tiếng bước chân êm đềm đã đi xa thật xa
Người về nơi đâu?

[Bridge: Thơm (Da LAB) & Hoàng Tôn]

Chẳng cần em đến với anh
Chỉ cần anh thấy bóng em là dấu yêu, woah
Vì lời em đã lãng quên để giờ sao đi mãi?

[Chorus: Thỏ (Da LAB), Lê Xuân Tiền, Hoàng Tôn & Thơm (Da LAB)]

Người yêu em hỡi
Giờ này em có biết anh nơi phương trời
Tìm tình yêu đã lỡ bên nhau hôm nào
Để rồi những đắm say chỉ là những phút giây qua
Lời yêu em nói
Và lời em đã hứa bên anh thật lâu
Giờ chỉ nghe thấy tiếng lá rơi bên thềm
Tiếng bước chân êm đềm đã đi xa thật xa
Người về nơi đâu?

Người về nơi đâu - Unofficial Fan-made English Singable Translation/Adaptation by @n.h.a.h.n & @vannelyse & @vickydoofdoof
- Nhà Thám Hiểm -

Just say you forget me
So, I know that you will do
So, I know our love has gone
Solitude, night by night
With the memories
You left behind right here
The love we had
_______________________________
Oh, my dearest
If only you knew I’m worlds away
Searching for the love that’s gone astray
The passion we owned faded into moments
Sweet words you said
And promised you’ll forever be mine
Now all that’s left is soft fallen leaves
Gentle steps I grieve and fade out of sight
Where have you gone?
___________________________
And once again, life after life
I keep dreaming and longing
You come to me, in our embrace
Burn dark desire within us
When our hands are lacing tight
Your lips drown me in the deep dive
Wake up in the sorrowful void, all alone with
A pain that never finds its end
I don''t know until when
Love opens up a path for me
So I can stop looking for you
In those long dreams every night, dear
_________________________
Oh, my dearest
If only you knew I’m worlds away
Searching for the love that’s gone astray
The passion we owned faded into moments
Sweet words you said
And promised you’ll forever be mine
Now all that’s left is soft fallen leaves
Gentle steps I grieve and fade out of sight
Where have you gone?
__________________________
Don''t need you by my side
I just need to see you, that is love, woah
Since you forgot your words, you left me forever
_____________________
Oh, my dearest
If only you knew I’m worlds away
Searching for the love that’s gone astray
The passion we owned faded into moments
Sweet words you said
And promised you’ll forever be mine
Now all that’s left is soft fallen leaves
Gentle steps I grieve and fade out of sight
Where have you gone?';
update public.performances set lyrics = '[Intro: Đại Nghĩa]

Sáo bay bay mãi không về
Quên câu hẹn ước nguyện thề ngày xưa
Trăng tàn, hiên lạnh, song thưa
Mình anh gối chiếc, gió đưa nỗi sầu

[Verse 1: Đại Nghĩa, Nguyễn Văn Chung, Thanh Duy & BB Trần]

Ngày xưa em như chim sáo
Sống vô tư hay mộng mơ nhiều
Nhìn em đi qua cuối xóm
Làn tóc mây bay má ửng hồng
Chiều nay theo em anh bước
Bước bên em trên con đường làng
Nhìn em anh như muốn nói
Này cô bé kia chờ anh đi cùng

[Chorus: Đại Nghĩa, Thanh Duy, BB Trần]

Ô hay, em này kỳ ghê
Người ta đi về chung đường, thời kệ người ta
Cớ sao em vội đi mau
Để khi ngoảnh lại, nhìn nhau em thẹn thùng?
Em ơi, đường về còn xa
Để anh đưa về, đưa về anh chẳng tính công
Dẫu mai em có lấy chồng
Anh xin làm người, làm người đưa sáo qua sông

[Verse 2: Nguyễn Văn Chung, Thanh Duy & All]

Vắng tiếng sáo chốn ấy có một người
Ngồi đành cất hết những nỗi nhớ chẳng biết nói thành lời
Dù lòng mình giờ là buồn hay vui
Thì vẫn cứ muốn viết tiếp những khúc ca yêu đời
Từng làn điệu rộn ràng dân ca
Từng giọng hò ngọt ngào ngân nga
Cho những con người đang ở phương xa
Cũng nhìn thấy ấm áp hình bóng quê nhà
Cất tiếng hót vang trên bầu trời
Nằm lòng son mãi sáo ơi?
Qua đếm tối ban mai rực vàng
Là ngày sáo hoá phượng hoàng

[Chorus: Đại Nghĩa & Thanh Duy]

Sáo ơi bây chừ ngồi đây chờ ai ai chờ
Thôi rồi hết đợi hết trông
Trách cho số kiếp bọt bèo
Duyên kia chẳng đặng
Thì đành nhìn sáo sang sông

[Breakdown: All & Thanh Duy]

Ngày xưa em như chim sáo
Sống vô tư hay mộng mơ nhiều
(Em như chim sáo)
Ngày xưa em như chim sáo
Ai đem con sáo đi rồi

[Outro: All & Thanh Duy]

Cất tiếng hót vang trên bầu trời
Nằm lòng son mãi sáo ơi?
(Ai đem vang sáo)
Qua đếm tối ban mai rực vàng
Là ngày sáo hoá phượng hoàng
(Sổ lồng)' where slug = 'chim-sao-ngay-xua' and performance_round_id = (select id from public.performance_rounds where slug = 'cong-dien-2') and lyrics = '[Intro: Đại Nghĩa]

Sáo bay bay mãi không về
Quên câu hẹn ước nguyện thề ngày xưa
Trăng tàn, hiên lạnh, song thưa
Mình anh gối chiếc, gió đưa nỗi sầu

[Verse 1: Đại Nghĩa, Nguyễn Văn Chung, Thanh Duy & BB Trần]

Ngày xưa em như chim sáo
Sống vô tư hay mộng mơ nhiều
Nhìn em đi qua cuối xóm
Làn tóc mây bay má ửng hồng
Chiều nay theo em anh bước
Bước bên em trên con đường làng
Nhìn em anh như muốn nói
Này cô bé kia chờ anh đi cùng

[Chorus: Đại Nghĩa, Thanh Duy, BB Trần]

Ô hay, em này kỳ ghê
Người ta đi về chung đường, thời kệ người ta
Cớ sao em vội đi mau
Để khi ngoảnh lại, nhìn nhau em thẹn thùng?
Em ơi, đường về còn xa
Để anh đưa về, đưa về anh chẳng tính công
Dẫu mai em có lấy chồng
Anh xin làm người, làm người đưa sáo qua sông

[Verse 2: Nguyễn Văn Chung, Thanh Duy & All]

Vắng tiếng sáo chốn ấy có một người
Ngồi đành cất hết những nỗi nhớ chẳng biết nói thành lời
Dù lòng mình giờ là buồn hay vui
Thì vẫn cứ muốn viết tiếp những khúc ca yêu đời
Từng làn điệu rộn ràng dân ca
Từng giọng hò ngọt ngào ngân nga
Cho những con người đang ở phương xa
Cũng nhìn thấy ấm áp hình bóng quê nhà
Cất tiếng hót vang trên bầu trời
Nằm lòng son mãi sáo ơi?
Qua đếm tối ban mai rực vàng
Là ngày sáo hoá phượng hoàng

[Chorus: Đại Nghĩa & Thanh Duy]

Sáo ơi bây chừ ngồi đây chờ ai ai chờ
Thôi rồi hết đợi hết trông
Trách cho số kiếp bọt bèo
Duyên kia chẳng đặng
Thì đành nhìn sáo sang sông

[Breakdown: All & Thanh Duy]

Ngày xưa em như chim sáo
Sống vô tư hay mộng mơ nhiều
(Em như chim sáo)
Ngày xưa em như chim sáo
Ai đem con sáo đi rồi

[Outro: All & Thanh Duy]

Cất tiếng hót vang trên bầu trời
Nằm lòng son mãi sáo ơi?
(Ai đem vang sáo)
Qua đếm tối ban mai rực vàng
Là ngày sáo hoá phượng hoàng
(Sổ lồng)
______
Engsub - with multiple options
cre: @wildflashovertheduck
[Intro: Đại Nghĩa]
Sáo bay/ bay mãi/ không về
(Starling all flew, all gone)

Quên câu hẹn ước/nguyện thề ngày xưa
(Forgot our vows we made before)

Trăng tàn, hiên lạnh, song thưa
(Moonfall, cold porch, few bars)

Mình anh/ gối chiếc, gió đưa/ nỗi sầu
(Just one pillow, wind blows sorrows)

[Verse 1: Đại Nghĩa, Nguyễn Văn Chung, Thanh Duy & BB Trần]
Ngày xưa/ em như chim sáo
(Back when you’re like starlings)

Sống vô tư/ hay mộng mơ nhiều
(Live freely, have many dreams)

Nhìn em/ đi qua cuối xóm
(When you’re across the hamlet)
(You were across the street)
(When you’re across the street)

Làn tóc mây/ bay má ửng hồng
(Silky hair/ blows rosy cheeks)

Chiều nay/ theo em anh bước
(This time I follow you)

Bước bên em/ trên con đường làng
(Walk with you on village path)

Nhìn em/anh như muốn nói
(See you, I want to ask)

Này cô bé kia/ chờ anh đi cùng
(Hey little girl, please wait for me)

[Chorus: Đại Nghĩa, Thanh Duy, BB Trần]
Ô hay, em này kỳ ghê
(Oh wait, what’s wrong with you?)

Người ta đi về/ chung đường, thời kệ người ta
(They come with you/ along, oh never mind)

Cớ sao/ em vội đi mau
(But why, you’re leaving soon)

Để khi ngoảnh lại, nhìn nhau, em thẹn thùng
(When looking back, eyes meet; you are shy)

Em ơi, đường về còn xa
(Hey girl, your home’s still far)

Để anh đưa về, đưa về/ anh chẳng tính công
(Let me pick you/ up home; I’m willing to)

Dẫu mai/ em có lấy chồng
(For when you get married)

Anh xin làm người, làm người/ đưa sáo qua sông
(I will be your/ boatman, bring starling home)

[Verse 2: Nguyễn Văn Chung, Thanh Duy & All]
Vắng tiếng sáo/ chốn ấy có một người
(Without chirps, that place had a guy)
(Without flutes, that place had a guy)

Ngồi đành cất hết/ những nỗi nhớ/ chẳng biết nói thành lời
(Have to hold the /memories, don’t know what to say)

Dù lòng mình giờ là buồn hay vui
(Even if I’m in joy or blue)

Thì vẫn cứ muốn viết tiếp/ những khúc ca yêu đời
(I still want to write down cheerful melodies)

Từng làn điệu rộn ràng/ dân ca
(From bustling folk-melodies)

Từng giọng hò ngọt ngào/ ngân nga
(To the voices humming sweetly)

Cho những con người đang ở phương xa
(For everyone who’s far from home)

Cũng nhìn thấy ấm áp hình bóng quê nhà
(They can feel the warmth of their homeland)


Cất tiếng hót/ vang trên/ bầu trời
(For our voices humbling the sky)

Nằm lòng son mãi, sáo ơi?
(Why still in cage, starling?)

Qua đếm tối/ ban mai rực vàng
(Through the dark, when blossoms bloom)

Là ngày sáo hóa/ phượng hoàng
(It’s time phoenix was born)
(That a phoenix was born) cre: @wildflashovertheduck


[Chorus: Đại Nghĩa & Thanh Duy]
Sáo ơi/ bây chừ ngồi đây/ chờ ai ai chờ
(Starlings, why still sit here, waiting for whom?)

Thôi rồi/ hết đợi hết trông
(That’s it, cannot wait more)

Trách cho/ số kiếp bọt bèo
(It’s all what the fate is)

Duyên kia/ chẳng đặng
(Red string has snapped)

Thì đành nhìn sáo sang sông
(Watching the starling flew)
(Then watch the starling flew)

[Breakdown: All & Thanh Duy]
Ngày xưa/ em như chim sáo
(There was a small starling)

Sống vô tư/ hay mộng mơ nhiều
(Live freely, have many dreams)

(Em như chim sáo)
(Like a starling)

Ngày xưa/ em như chim sáo
(There was a small starling)

Ai đem con sáo đi rồi
(Who brings my bird away)
(Who brings my dear away)
(Who sets my bird freeeeee)

[Outro: All & Thanh Duy]
Cất /tiếng hót/ vang trên bầu trời
(For our voices humbling the sky)

Nằm lòng son mãi, sáo ơi?
(Why still in cage, starling?)

Qua đêm tối/ ban mai/ rực vàng
(Through the dark when blossom blooms)

(Ai đem con sáo)
(Who brings my dear)
(Who brings my bird)

Là ngày sáo hóa phượng hoàng
(It’s time a phoenix was born)
(That a phoenix was born)

(Sổ lồng)
(Set free)';

commit;

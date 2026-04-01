[Research you did]
* ফ্যাক্টরি কনস্ট্রাকটর - যে জিনিসগুলো আমাদের ম্যানুয়ালি দেওয়ার দরকার নেই (কারণ এগুলো অটোমেটিক তৈরি হওয়া উচিত)

* Dependency Injection -

* copyWith- যেহেতু আমরা final ব্যবহার করেছি, তাই আমরা চাইলেই সরাসরি ভ্যালু পরিবর্তন করতে পারবো না। তাই copyWith ব্যবহার করে আমরা পুরনো অবজেক্টের সব ডাটা কপি করি এবং শুধু যেটুকু বদলানো দরকার, সেটুকুকে নতুন ভ্যালু দিয়ে একটা নতুন অবজেক্ট তৈরি করি।

* Constructor প্রাইভেট - ClassName._(); দিয়ে এই ক্লাসগুলোর Constructor-কে প্রাইভেট (Private) করে দেওয়া হয়। ._() লিখে দরজায় তালা লাগিয়ে দিয়েছে যাতে ভুল করেও কেউ এই ক্লাসের অবজেক্ট তৈরি করে মেমরি নষ্ট না করে।
অবজেক্ট বনাম স্ট্যাটিক - অবজেক্ট তৈরি হওয়া: var box = HiveBoxes(); লেখো, তখন মেমরিতে ওই ক্লাসের জন্য একটা আলাদা জায়গা (Heap memory) বরাদ্দ হয়। এটাকে বলে Instantiation। বারবার নতুন করে জায়গা দখল হবে |
স্ট্যাটিক মেম্বার: যখন তুমি কোনো ভেরিয়েবলের আগে static লেখো, তখন সেটা আর "অবজেক্টের" সম্পত্তি থাকে না, সেটা হয়ে যায় সরাসরি "ক্লাসের" সম্পত্তি।
HiveBoxes.schedules কল করার সময় ডার্ট (Dart) শুধু ক্লাসের ভেতরে উঁকি দিয়ে ওই স্ট্রিংটা ('schedules_box') নিয়ে আসে। সে পুরো ক্লাসটাকে মেমরিতে "অবজেক্ট" হিসেবে কপি করে না।
১ বার কল করো আর ১০০০ বার কল করো, মেমরিতে ওই একটা স্ট্রিং-ই থাকবে। বারবার নতুন করে জায়গা দখল হবে না।

* Hive Adapter - Hive ডাটাবেস ডিফল্টভাবে শুধু সাধারণ ডাটা (যেমন: String, int, bool) চেনে . কাস্টম অবজেক্টকে বাইনারি ডাটায় রূপান্তর করে সেভ করার জন্য এবং আবার ডাটাবেস থেকে রিড করার জন্য একজন "অনুবাদক" বা Adapter প্রয়োজন।

* withUpdatedState - একটা helper function, যেটা
পুরোনো state নিয়ে তার ভিতরের নির্দিষ্ট মান আপডেট করে নতুন state return করে

[Technical challenge you solved]
* স্টেট লজিক - select time has a bug like when initially i give recent time they r showing an error :Please select a future time. so after that i change my time then try to save again still samee error showing 

[Document features you couldn't implement]
couldn't implment riverpod i use bloc . i can learn river pod if you want .
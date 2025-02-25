// chatbot_data.dart

// Function to get chatbot response based on query and language
String getChatbotResponse(String query, String language) {
  // Trim the query to avoid leading or trailing spaces
  query = query.trim().toLowerCase();

  // Handle different languages
  if (language == 'English') {
    return _getResponseInEnglish(query);
  } else if (language == 'Hindi') {
    return _getResponseInHindi(query);
  } else if (language == 'Tamil') {
    return _getResponseInTamil(query);
  } else if (language == 'Telugu') {
    return _getResponseInTelugu(query);
  } else {
    return 'Sorry, I didn\'t understand that.';
  }
}

// Responses in English
String _getResponseInEnglish(String query) {
  if (query.contains('hello') ||
      query.contains('hi') ||
      query.contains('hey')) {
    return 'Hello! How can I assist you with your livestock today?';
  } else if (query.contains('how are you')) {
    return 'I am just a bot, but I’m here to help! How can I assist you today?';
  } else if (query.contains('good morning')) {
    return 'Good morning! How can I help with your livestock care today?';
  } else if (query.contains('good evening')) {
    return 'Good evening! How can I assist you with your livestock today?';
  } else if (query.contains('bye') || query.contains('goodbye')) {
    return 'Goodbye! Feel free to ask me anything anytime!';
  } else if (query.contains('thank you') || query.contains('thanks')) {
    return 'You’re welcome! If you need any help, feel free to ask.';
  } else if (query.contains('livestock') || query.contains('animals')) {
    return 'Livestock management is crucial for maintaining a healthy farm. Ensure they have proper shelter, food, and care for their well-being.';
  } else if (query.contains('cow') || query.contains('cattle')) {
    return 'Cows require proper housing, balanced feed, and regular health checkups. Make sure they have access to fresh water and are protected from extreme weather conditions.';
  } else if (query.contains('goat')) {
    return 'Goats are hardy animals but need proper shelter and fencing to prevent them from wandering. They enjoy grazing and require a balanced diet to stay healthy.';
  } else if (query.contains('chicken') ||
      query.contains('hen') ||
      query.contains('poultry')) {
    return 'Chickens need a clean, dry, and well-ventilated coop. Provide them with enough space to roam and ensure they are fed with a balanced diet that includes grains, vegetables, and protein.';
  } else if (query.contains('sheep')) {
    return 'Sheep are social animals and should be kept in groups. Ensure they have access to high-quality forage and fresh water. Regular deworming and hoof care are essential.';
  } else if (query.contains('pig')) {
    return 'Pigs require clean and dry housing with plenty of space to root around. Their diet should be rich in fiber and nutrients, and they need access to fresh water at all times.';
  } else if (query.contains('duck')) {
    return 'Ducks require access to clean water for swimming and foraging. They also need a secure, dry shelter at night and a balanced diet including grains and vegetables.';
  } else if (query.contains('horse') || query.contains('pony')) {
    return 'Horses need plenty of space, proper shelter, and a balanced diet with hay, grains, and fresh water. Regular hoof care and vaccinations are also important.';
  } else if (query.contains('rabbit')) {
    return 'Rabbits require clean, dry cages with adequate ventilation. They thrive on a diet of hay, fresh vegetables, and clean water. Ensure they have access to space to exercise and chew on safe items for their teeth.';
  } else if (query.contains('camel')) {
    return 'Camels are desert animals, so they can withstand extreme heat. They need plenty of water, quality feed, and protection from extreme weather. Camels are also used for milk, meat, and transportation.';
  } else if (query.contains('llama') || query.contains('alpaca')) {
    return 'Llamas and alpacas need a clean, dry area for shelter. They should be provided with hay, fresh water, and regular grooming, particularly their fleece.';
  } else if (query.contains('health')) {
    return 'Ensure your livestock are given regular health checkups, vaccinations, and are fed a balanced diet. Consult a vet if any unusual signs of illness appear.';
  } else if (query.contains('breeding')) {
    return 'Breeding animals should be done responsibly. Ensure that both the male and female animals are healthy and at an appropriate age for breeding.';
  } else if (query.contains('milk')) {
    return 'Milk production in cows or goats requires a proper diet, hydration, and stress-free environment. Regular milking at the same time each day is also crucial for optimal yield.';
  } else if (query.contains('weight gain') || query.contains('weight loss')) {
    return 'For weight gain, ensure your animals have a high-quality diet with enough calories. For weight loss, reduce their intake and consult a vet for any underlying health issues.';
  } else if (query.contains('feeding schedule')) {
    return 'A feeding schedule should be consistent. For cows and goats, feed them twice a day. Chickens should have access to food throughout the day, and pigs should be fed in the morning and evening.';
  } else if (query.contains('shearing')) {
    return 'Shearing sheep should be done in the spring when the weather is warm enough. Regular shearing helps keep sheep healthy and free from parasites.';
  } else if (query.contains('foot care') || query.contains('hooves')) {
    return 'Proper hoof care is essential for livestock, especially cows and sheep. Trim their hooves regularly and check for signs of infection or injury.';
  } else if (query.contains('vaccination schedule')) {
    return 'Consult with your veterinarian for the appropriate vaccination schedule for each type of livestock. Typically, vaccines are given annually or semi-annually.';
  } else if (query.contains('parasite control')) {
    return 'Parasite control is essential for all livestock. Use dewormers or topical treatments as recommended by your vet to keep your animals free from parasites.';
  } else if (query.contains('pasture management')) {
    return 'Good pasture management involves rotating grazing areas to avoid overgrazing. Ensure the pasture is free from toxic plants and provides adequate nutrition.';
  } else if (query.contains('breeding cycle') ||
      query.contains('estrus cycle')) {
    return 'The breeding cycle in cows typically lasts about 21 days. For goats, it’s about 18-24 days. Ensure they are bred during their estrus cycle for successful conception.';
  } else if (query.contains('milk production')) {
    return 'To increase milk production, ensure your dairy cows or goats are well-fed with a high-energy diet, fresh water, and are milked regularly.';
  } else if (query.contains('egg production') ||
      query.contains('chicken egg')) {
    return 'Chickens generally start laying eggs at about 5-6 months of age. Ensure they have enough calcium in their diet, and provide a stress-free environment for consistent egg production.';
  } else if (query.contains('gestation period') ||
      query.contains('pregnancy')) {
    return 'The gestation period for cows is approximately 280 days, while goats have a gestation period of around 150 days. Provide them with proper nutrition and rest during pregnancy.';
  } else if (query.contains('livestock breeding techniques')) {
    return 'In livestock breeding, techniques like artificial insemination or natural breeding methods can be used. Be sure to monitor health and fertility regularly.';
  } else if (query.contains('sick animal care')) {
    return 'If your animal is sick, isolate it from the rest of the herd, provide supportive care such as hydration, and consult a veterinarian immediately for a diagnosis and treatment plan.';
  } else if (query.contains('stress in animals')) {
    return 'Stress in animals can be caused by overcrowding, sudden temperature changes, or poor nutrition. Create a calm and comfortable environment to reduce stress in your livestock.';
  } else if (query.contains('watering system')) {
    return 'Provide your animals with constant access to clean, fresh water. Consider installing an automatic watering system or a trough that is checked daily for cleanliness.';
  } else if (query.contains('fence maintenance')) {
    return 'Regularly check the fences for any damage or weak spots. Ensure the fence is high enough and strong enough to keep animals contained and safe from predators.';
  } else if (query.contains('livestock identification')) {
    return 'Livestock identification can be done through ear tags, tattoos, or microchipping. This helps with tracking and record-keeping, especially for breeding and health management.';
  } else if (query.contains('livestock safety')) {
    return 'Ensure that your livestock are safe from predators by having proper fencing, shelters, and nighttime security. Regularly check for any signs of distress or injuries.';
  } else if (query.contains('predator control')) {
    return 'Predator control methods include installing secure fencing, using guard animals like dogs or llamas, and ensuring that the animals are kept in well-lit, protected areas at night.';
  } else if (query.contains('animal behavior')) {
    return 'Observe your livestock for any unusual behavior such as aggression, lethargy, or changes in eating patterns. These could indicate health problems or stress.';
  } else if (query.contains('fertility issues')) {
    return 'Fertility issues in livestock can be caused by poor nutrition, stress, or illness. A vet can perform tests to diagnose the issue and suggest remedies such as hormonal treatments or dietary changes.';
  } else if (query.contains('herd management')) {
    return 'Effective herd management involves monitoring the health and well-being of all animals in the group, controlling breeding, and ensuring proper nutrition and care for every individual.';
  } else if (query.contains('heat stress')) {
    return 'Heat stress in animals, especially cattle, goats, and poultry, can lead to reduced productivity and health issues. Ensure they have access to shade, cool water, and a well-ventilated living area.';
  } else if (query.contains('lactation period')) {
    return 'The lactation period in cows typically lasts around 10 months. During this time, they should be provided with sufficient nutrition to maintain milk production.';
  } else if (query.contains('colostrum')) {
    return 'Colostrum is the first milk produced by cows, goats, and other mammals after giving birth. It is rich in antibodies and should be provided to newborns within the first few hours of life.';
  } else if (query.contains('deworming schedule')) {
    return 'A deworming schedule for livestock depends on the type of animal and local environmental factors. Typically, deworming should be done twice a year or as advised by your veterinarian.';
  } else if (query.contains('foot rot')) {
    return 'Foot rot is a common disease in sheep and cattle. It causes swelling and infection in the hooves and can be treated with antibiotics and regular foot care.';
  } else if (query.contains('weather care')) {
    return 'During extreme weather conditions, ensure your livestock have proper shelter, plenty of food, and access to fresh water. Protect them from cold, rain, or extreme heat to prevent stress and health problems.';
  } else {
    return 'Sorry, I didn\'t understand your question. Can you please rephrase or ask about your livestock?';
  }
}

// Responses in Hindi
String _getResponseInHindi(String query) {
  if (query.contains('hello') ||
      query.contains('hi') ||
      query.contains('hey')) {
    return 'नमस्ते! आज मैं आपकी मवेशियों के देखभाल में कैसे मदद कर सकता हूँ?';
  } else if (query.contains('how are you')) {
    return 'मैं सिर्फ एक बॉट हूँ, लेकिन मैं यहाँ आपकी मदद करने के लिए हूँ! आज मैं आपकी कैसे मदद कर सकता हूँ?';
  } else if (query.contains('good morning')) {
    return 'सुप्रभात! आज मैं आपकी मवेशियों की देखभाल में कैसे मदद कर सकता हूँ?';
  } else if (query.contains('good evening')) {
    return 'शुभ संध्या! आज मैं आपकी मवेशियों के साथ कैसे मदद कर सकता हूँ?';
  } else if (query.contains('bye') || query.contains('goodbye')) {
    return 'अलविदा! कभी भी मुझसे कुछ भी पूछ सकते हैं!';
  } else if (query.contains('thank you') || query.contains('thanks')) {
    return 'आपका स्वागत है! अगर आपको किसी भी मदद की आवश्यकता हो, तो बेझिजक पूछें।';
  } else if (query.contains('livestock') || query.contains('animals')) {
    return 'मवेशी प्रबंधन एक स्वस्थ फार्म बनाए रखने के लिए महत्वपूर्ण है। सुनिश्चित करें कि उन्हें उचित आश्रय, भोजन और देखभाल मिल रही है।';
  } else if (query.contains('cow') || query.contains('cattle')) {
    return 'गायों को उचित आवास, संतुलित आहार और नियमित स्वास्थ्य जांच की आवश्यकता होती है। सुनिश्चित करें कि उन्हें ताजे पानी तक पहुँच प्राप्त हो और वे अत्यधिक मौसम से सुरक्षित रहें।';
  } else if (query.contains('goat')) {
    return 'बकरियाँ मजबूत जानवर होती हैं लेकिन उन्हें उचित आश्रय और बाड़ेबंदी की आवश्यकता होती है ताकि वे भटक न जाएं। वे घास चरने का आनंद लेती हैं और स्वस्थ रहने के लिए संतुलित आहार की आवश्यकता होती है।';
  } else if (query.contains('chicken') ||
      query.contains('hen') ||
      query.contains('poultry')) {
    return 'मुर्गियों को एक साफ, सूखा और अच्छी तरह से हवादार बाड़े की आवश्यकता होती है। उन्हें घूमने के लिए पर्याप्त स्थान दें और यह सुनिश्चित करें कि उन्हें संतुलित आहार मिले, जिसमें अनाज, सब्जियाँ और प्रोटीन शामिल हो।';
  } else if (query.contains('sheep')) {
    return 'भेड़े सामाजिक जानवर होती हैं और उन्हें समूहों में रखा जाना चाहिए। सुनिश्चित करें कि उनके पास उच्च गुणवत्ता वाला चारा और ताजे पानी उपलब्ध हो। नियमित कृमिनाशक और पंजे की देखभाल आवश्यक है।';
  } else if (query.contains('pig')) {
    return 'सूअरों को साफ और सूखा आवास चाहिए जिसमें उन्हें घुसने के लिए पर्याप्त स्थान हो। उनका आहार फाइबर और पोषक तत्वों से भरपूर होना चाहिए, और उन्हें हमेशा ताजे पानी की उपलब्धता होनी चाहिए।';
  } else if (query.contains('duck')) {
    return 'हंसों को तैरने और खाने के लिए साफ पानी चाहिए। उन्हें रात के समय एक सुरक्षित, सूखा आश्रय और एक संतुलित आहार, जिसमें अनाज और सब्जियाँ शामिल हों, की आवश्यकता होती है।';
  } else if (query.contains('horse') || query.contains('pony')) {
    return 'घोड़ों को पर्याप्त स्थान, उचित आश्रय और हय, अनाज और ताजे पानी के साथ संतुलित आहार की आवश्यकता होती है। नियमित पंजे की देखभाल और टीकाकरण भी महत्वपूर्ण है।';
  } else if (query.contains('rabbit')) {
    return 'खरगोशों को साफ, सूखे पिंजरों की आवश्यकता होती है, जिसमें उचित हवादारी हो। वे घास, ताजे सब्जियों और साफ पानी से बने आहार पर फलते-फूलते हैं। यह सुनिश्चित करें कि उन्हें व्यायाम करने और अपने दांतों के लिए सुरक्षित वस्तुओं को चबाने का स्थान मिले।';
  } else if (query.contains('camel')) {
    return 'ऊंट रेगिस्तान के जानवर होते हैं, इसलिए वे अत्यधिक गर्मी सह सकते हैं। उन्हें पर्याप्त पानी, गुणवत्ता वाला आहार और चरम मौसम से सुरक्षा की आवश्यकता होती है। ऊंटों का उपयोग दूध, मांस और परिवहन के लिए भी किया जाता है।';
  } else if (query.contains('llama') || query.contains('alpaca')) {
    return 'लामा और अल्पाका को आश्रय के लिए एक साफ, सूखा स्थान चाहिए। उन्हें हय, ताजे पानी और नियमित संवारने की आवश्यकता होती है, विशेष रूप से उनके ऊन की।';
  } else if (query.contains('health')) {
    return 'सुनिश्चित करें कि आपके मवेशियों को नियमित स्वास्थ्य जांच, टीकाकरण प्राप्त हो और उन्हें संतुलित आहार मिले। किसी भी असामान्य बीमारी के संकेत दिखने पर एक पशु चिकित्सक से संपर्क करें।';
  } else if (query.contains('breeding')) {
    return 'जानवरों का प्रजनन जिम्मेदारी से किया जाना चाहिए। सुनिश्चित करें कि दोनों नर और मादा जानवर स्वस्थ हों और प्रजनन के लिए उचित आयु में हों।';
  } else if (query.contains('milk')) {
    return 'गायों या बकरियों में दूध उत्पादन के लिए उचित आहार, जलयोजन और तनावमुक्त वातावरण की आवश्यकता होती है। दूध निकालने का नियमित समय होना भी उचित उपज के लिए महत्वपूर्ण है।';
  } else if (query.contains('weight gain') || query.contains('weight loss')) {
    return 'वजन बढ़ाने के लिए, सुनिश्चित करें कि आपके जानवरों को उच्च गुणवत्ता वाला आहार मिले जिसमें पर्याप्त कैलोरी हो। वजन घटाने के लिए, उनका आहार कम करें और किसी भी स्वास्थ्य समस्या के लिए पशु चिकित्सक से संपर्क करें।';
  } else if (query.contains('feeding schedule')) {
    return 'खानपान की अनुसूची स्थिर होनी चाहिए। गायों और बकरियों को दिन में दो बार खिलाएं। मुर्गियों को पूरे दिन भोजन की पहुंच होनी चाहिए, और सूअरों को सुबह और शाम को खिलाया जाना चाहिए।';
  } else if (query.contains('shearing')) {
    return 'भेड़ों की शेयरिंग वसंत में की जानी चाहिए जब मौसम पर्याप्त गर्म हो। नियमित शेयरिंग से भेड़ों को स्वस्थ बनाए रखने और परजीवियों से मुक्त रखने में मदद मिलती है।';
  } else if (query.contains('foot care') || query.contains('hooves')) {
    return 'मवेशियों के लिए उचित पंजे की देखभाल आवश्यक है, खासकर गायों और भेड़ों के लिए। उनके पंजों को नियमित रूप से काटें और संक्रमण या चोट के संकेतों की जांच करें।';
  } else if (query.contains('vaccination schedule')) {
    return 'प्रत्येक प्रकार के मवेशियों के लिए उपयुक्त टीकाकरण अनुसूची के लिए अपने पशु चिकित्सक से संपर्क करें। सामान्यतः, टीकाकरण वार्षिक या अर्धवार्षिक रूप से किए जाते हैं।';
  } else if (query.contains('parasite control')) {
    return 'परजीवी नियंत्रण सभी मवेशियों के लिए महत्वपूर्ण है। अपने पशु चिकित्सक द्वारा अनुशंसित कृमिनाशकों या टॉपिकल उपचार का उपयोग करके अपने जानवरों को परजीवियों से मुक्त रखें।';
  } else if (query.contains('pasture management')) {
    return 'अच्छे चरागाह प्रबंधन में चराई क्षेत्रों का घुमाव करना शामिल है ताकि अधिक चराई से बचा जा सके। सुनिश्चित करें कि चरागाह में विषैले पौधे न हों और यह पर्याप्त पोषण प्रदान करता हो।';
  } else if (query.contains('breeding cycle') ||
      query.contains('estrus cycle')) {
    return 'गायों में प्रजनन चक्र सामान्यतः लगभग 21 दिनों का होता है। बकरियों में यह लगभग 18-24 दिनों का होता है। सुनिश्चित करें कि वे सफल गर्भाधान के लिए अपने एस्त्रस चक्र के दौरान प्रजनन के लिए जोड़े जाएं।';
  } else if (query.contains('milk production')) {
    return 'दूध उत्पादन बढ़ाने के लिए, सुनिश्चित करें कि आपकी डेयरी गायों या बकरियों को उच्च ऊर्जा वाले आहार, ताजे पानी की आपूर्ति और नियमित रूप से दूध निकाला जाए।';
  } else if (query.contains('egg production') ||
      query.contains('chicken egg')) {
    return 'मुर्गियाँ सामान्यत: लगभग 5-6 महीने की उम्र में अंडे देना शुरू करती हैं। सुनिश्चित करें कि उन्हें अपने आहार में पर्याप्त कैल्शियम मिले और अंडे उत्पादन के लिए तनावमुक्त वातावरण प्रदान करें।';
  } else if (query.contains('gestation period') ||
      query.contains('pregnancy')) {
    return 'गायों का गर्भधारण काल लगभग 280 दिन होता है, जबकि बकरियों का गर्भधारण काल लगभग 150 दिन का होता है। गर्भवती होने पर उन्हें उचित पोषण और विश्राम प्रदान करें।';
  } else if (query.contains('livestock breeding techniques')) {
    return 'मवेशी प्रजनन में कृत्रिम गर्भाधान या प्राकृतिक प्रजनन विधियों जैसी तकनीकों का उपयोग किया जा सकता है। स्वास्थ्य और प्रजनन क्षमता की निगरानी नियमित रूप से करें।';
  } else if (query.contains('sick animal care')) {
    return 'अगर आपका जानवर बीमार है, तो उसे बाकी झुंड से अलग कर दें, समर्थन प्रदान करें जैसे हाइड्रेशन और तुरंत एक पशु चिकित्सक से संपर्क करें।';
  } else if (query.contains('stress in animals')) {
    return 'जानवरों में तनाव अत्यधिक भीड़, अचानक तापमान परिवर्तन, या खराब पोषण से हो सकता है। तनाव कम करने के लिए शांत और आरामदायक वातावरण बनाएं।';
  } else if (query.contains('watering system')) {
    return 'अपने जानवरों को लगातार साफ और ताजे पानी की आपूर्ति प्रदान करें। स्वचालित जल आपूर्ति प्रणाली या ट्रॉफ स्थापित करने पर विचार करें और उसकी सफाई का दैनिक आधार पर निरीक्षण करें।';
  } else if (query.contains('fence maintenance')) {
    return 'बाड़ का नियमित रूप से निरीक्षण करें ताकि कोई भी क्षति या कमजोर स्थान ना हो। सुनिश्चित करें कि बाड़ ऊँची और मजबूत हो, ताकि जानवरों को सुरक्षित रखा जा सके और शिकारियों से बचाया जा सके।';
  } else if (query.contains('livestock identification')) {
    return 'मवेशियों की पहचान कान टैग, टैटू या माइक्रोचिपिंग के द्वारा की जा सकती है। यह ट्रैकिंग और रिकॉर्ड-कीपिंग में मदद करता है, विशेष रूप से प्रजनन और स्वास्थ्य प्रबंधन में।';
  } else if (query.contains('livestock safety')) {
    return 'यह सुनिश्चित करें कि आपके मवेशी शिकारियों से सुरक्षित हैं, इसके लिए उचित बाड़े, आश्रय और रात्रि सुरक्षा होनी चाहिए। किसी भी तनाव या चोट के संकेतों के लिए नियमित रूप से जांच करें।';
  } else if (query.contains('predator control')) {
    return 'शिकारियों को नियंत्रित करने के तरीके में सुरक्षित बाड़े की स्थापना, कुत्तों या लामाओं जैसे संरक्षक जानवरों का उपयोग और यह सुनिश्चित करना शामिल है कि जानवरों को रात में उचित रूप से संरक्षित किया जाए।';
  } else if (query.contains('animal behavior')) {
    return 'अपने मवेशियों में किसी भी असामान्य व्यवहार जैसे आक्रामकता, सुस्ती, या खाने की आदतों में बदलाव पर ध्यान दें। यह स्वास्थ्य समस्याओं या तनाव को सूचित कर सकता है।';
  } else if (query.contains('fertility issues')) {
    return 'मवेशियों में प्रजनन समस्याएं खराब पोषण, तनाव, या बीमारी के कारण हो सकती हैं। एक पशु चिकित्सक परीक्षण कर सकता है और उपचार के सुझाव दे सकता है जैसे हार्मोनल उपचार या आहार में परिवर्तन।';
  } else if (query.contains('herd management')) {
    return 'प्रभावी झुंड प्रबंधन में समूह में सभी जानवरों के स्वास्थ्य और कल्याण की निगरानी, प्रजनन नियंत्रण, और हर व्यक्ति के लिए उचित पोषण और देखभाल सुनिश्चित करना शामिल है।';
  } else if (query.contains('heat stress')) {
    return 'गर्म तनाव, विशेष रूप से मवेशियों, बकरियों और मुर्गियों में, उत्पादकता और स्वास्थ्य समस्याओं का कारण बन सकता है। सुनिश्चित करें कि उन्हें छांव, ठंडा पानी, और अच्छी तरह से हवादार आवास मिलें।';
  } else if (query.contains('lactation period')) {
    return 'गायों में स्तनपान अवधि सामान्यत: लगभग 10 महीने तक रहती है। इस दौरान उन्हें पर्याप्त पोषण प्रदान किया जाना चाहिए ताकि दूध उत्पादन बनाए रखा जा सके।';
  } else if (query.contains('colostrum')) {
    return 'कोलोस्ट्रम वह पहला दूध होता है जो गायों, बकरियों और अन्य स्तनधारी जानवरों द्वारा जन्म के बाद उत्पादित होता है। यह एंटीबॉडी से भरपूर होता है और नवजातों को जन्म के पहले कुछ घंटों में प्रदान किया जाना चाहिए।';
  } else if (query.contains('deworming schedule')) {
    return 'मवेशियों के लिए कृमिनाशन की अनुसूची जानवरों के प्रकार और स्थानीय पर्यावरणीय कारकों पर निर्भर करती है। सामान्यतः, कृमिनाशन साल में दो बार किया जाता है या आपके पशु चिकित्सक के अनुसार।';
  } else if (query.contains('foot rot')) {
    return 'पंजे सड़न भेड़ों और मवेशियों में एक सामान्य रोग है। यह पंजों में सूजन और संक्रमण का कारण बनता है और एंटीबायोटिक्स और नियमित पंजे की देखभाल से इसका उपचार किया जा सकता है।';
  } else if (query.contains('weather care')) {
    return 'अत्यधिक मौसम की परिस्थितियों में, सुनिश्चित करें कि आपके मवेशियों को उचित आश्रय, पर्याप्त भोजन और ताजे पानी मिलें। ठंड, बारिश या अत्यधिक गर्मी से उन्हें बचाएं ताकि तनाव और स्वास्थ्य समस्याओं से बचा जा सके।';
  } else {
    return 'मुझे आपकी सवाल नहीं समझ आया। कृपया फिर से पूछें या मवेशियों के बारे में कुछ पूछें।';
  }
}

// Responses in Tamil
String _getResponseInTamil(String query) {
  if (query.contains('hello') ||
      query.contains('hi') ||
      query.contains('hey')) {
    return 'வணக்கம்! இன்று உங்கள் மாடுபட்டியை நான் எவ்வாறு உதவலாம்?';
  } else if (query.contains('how are you')) {
    return 'நான் ஒரு பொறியியலான பொட் தான், ஆனால் நான் உதவ உருவாக இருக்கின்றேன்! எப்படி உதவ வேண்டும்?';
  } else if (query.contains('good morning')) {
    return 'காலை வணக்கம்! இன்று உங்கள் மாடுபட்டியை பராமரிக்க நான் எவ்வாறு உதவ முடியும்?';
  } else if (query.contains('good evening')) {
    return 'மாலை வணக்கம்! இன்று உங்கள் மாடுபட்டியை நான் எவ்வாறு உதவ முடியும்?';
  } else if (query.contains('bye') || query.contains('goodbye')) {
    return 'பொறியியலானவர்களுக்கு விட்டு செல்கிறேன்! எப்போது வேண்டுமானாலும் என்னிடம் கேள்வி கேளுங்கள்!';
  } else if (query.contains('thank you') || query.contains('thanks')) {
    return 'நன்றி! நீங்கள் எதையும் கேட்க வேண்டுமானாலும், நான் உதவ தயாராக இருக்கின்றேன்.';
  } else if (query.contains('livestock') || query.contains('animals')) {
    return 'மாடுபட்டி பராமரிப்பு ஒரு ஆரோக்கியமான வேளாண்மை வாடிக்கையை பராமரிக்க முக்கியமானது. அவர்களுக்கு சரியான இடம், உணவு மற்றும் பராமரிப்பு வழங்குங்கள்.';
  } else if (query.contains('cow') || query.contains('cattle')) {
    return 'பசுக்கள் சரியான அடையாளம், சமநிலை உணவு மற்றும் வழக்கமான ஆரோக்கிய சோதனைகளுக்கு அவசியம் வேண்டும். அவர்களுக்கு புதிதாகிய நீர் மற்றும் சூடான வானிலை பராமரிப்பு வேண்டும்.';
  } else if (query.contains('goat')) {
    return 'ஆட்டுகள் மிகவும் வலுவான மிருகங்கள், ஆனால் அவைகளை சரியான பாதுகாப்பு மற்றும் வேலியான தடுப்புகள் தேவையாக இருக்கும். அவர்கள் பசிக்கவும் சமநிலை உணவுக்கு ஆரோக்கியமாக இருக்க வேண்டும்.';
  } else if (query.contains('chicken') ||
      query.contains('hen') ||
      query.contains('poultry')) {
    return 'கோழிகளுக்கு சுத்தமான, உலர்ந்த மற்றும் சரியான காற்றோட்டம் கொண்ட கூட்டு அவசியம். அவர்களுக்கு பரிமாற்றபட்ட உணவு மற்றும் போஷாக்குகள் உண்டாக்குங்கள்.';
  } else if (query.contains('sheep')) {
    return 'ஆடுகள் சமூக மிருகங்களாக இருக்கின்றன மற்றும் கூட்டத்தில் இருப்பதை விரும்புகின்றன. அவர்களுக்கு நவீன ஒட்டுகளும், தூய்மையான நீரையும் வழங்குங்கள்.';
  } else if (query.contains('pig')) {
    return 'பன்றிகளுக்கு சுத்தமான மற்றும் உலர்ந்த இடங்கள், சிறந்த உணவு, மற்றும் தொடர்ந்து புதிதாக நீர் வழங்கப்பட வேண்டும்.';
  } else if (query.contains('duck')) {
    return 'வாத்துகளுக்கு நீர் கரையூடல் மற்றும் உணவுகளை தேடுவதற்கான நீர் வேண்டும். அவர்கள் எப்போதும் உணவுக்கு முற்றிலும் தயாராக இருக்க வேண்டும்.';
  } else if (query.contains('horse') || query.contains('pony')) {
    return 'குதிரைகள் பெரும்பாலும் இடம், சரியான அடையாளம் மற்றும் சமநிலை உணவு வேண்டும். அவற்றின் கொழும்பு அங்கங்களின் பராமரிப்பும் போக்குவரத்து பணிகளும் முக்கியமாக இருக்கின்றன.';
  } else if (query.contains('rabbit')) {
    return 'முருகு மிருகங்களுக்கான சுத்தமான, உலர்ந்த மற்றும் சரியான வாயு குழுக்கள் அவசியம். அவர்களுடைய உணவு அவர்களுக்கு தேவையான போஷாக்கு உறுதி செய்யுங்கள்.';
  } else if (query.contains('camel')) {
    return 'உருளையெல்லாம், அவர்களுக்கு அதிகமாக நீர் மற்றும் நல்ல தரமான உணவு பரிசீலனை செய்ய வேண்டும்.';
  } else if (query.contains('llama') || query.contains('alpaca')) {
    return 'லாமா மற்றும் ஆல்பாகா மிருகங்களுக்கு சரியான அடையாளம் மற்றும் பாஸ்ட் பராமரிப்பு அவசியம்.';
  } else if (query.contains('health')) {
    return 'உங்கள் மாடுபட்டியில் ஆரோக்கிய பரிசோதனைகள், தடுப்புநோய், சரியான உணவு வழங்குவதில் உதவி செய்யுங்கள்.';
  } else if (query.contains('breeding')) {
    return 'பிராஜினிய மாடுபட்டியில் முடிவு முயற்சி மற்றும் பரிசோதனைகளை கொண்டு சரியான கருத்துக்கள் செய்வதன் மூலம் உகந்த முடிவுகளுக்கு எடுத்துச் செல்லலாம்.';
  } else if (query.contains('milk')) {
    return 'மாடு அல்லது ஆடு உட்பட்ட மாடுபட்டிகளுக்கு உணவு, நீர் மற்றும் பராமரிப்பு வழக்கமானதும் ஆகிறது.';
  } else if (query.contains('weight gain') || query.contains('weight loss')) {
    return 'உடல் பரிமாணத்தையும், அடிப்படை நேரத்தை வரையறுக்கும் சரியான பராமரிப்பு மிக முக்கியமாக இருக்கும்.';
  } else if (query.contains('feeding schedule')) {
    return 'பொருந்திய மற்றும் நிலையான உணவு பராமரிப்பு முறையை திட்டமிடுங்கள்.';
  } else if (query.contains('shearing')) {
    return 'ஆடுகளை பகலை எடுக்கும் உரிய பரிசு.';
  } else if (query.contains('foot care') || query.contains('hooves')) {
    return 'மாடுபட்டிக்கு பாட்டிலுள்ள கொழும்புகளை சரியான பராமரிப்பில் வேண்டிய பராமரிப்பு தரவேண்டும்.';
  } else if (query.contains('vaccination schedule')) {
    return 'தனிப்பட்டவருக்கான நோய்களைத் தடுக்கும் பொருட்கள் வழங்கும் சிகிச்சையை பரிந்துரைக்கின்றனர்.';
  } else if (query.contains('parasite control')) {
    return 'பாரசிடு மற்றும் கட்டுப்பாடு குறைந்தது எளிதாக வகுப்புத் தொலைபேசி ஊதியில் சேர்ந்து பராமரிக்கும் பிரிவு.';
  } else if (query.contains('pasture management')) {
    return 'சரியான பத்தியில் பராமரிப்பு சிந்தனை வழங்கல் அரிந்தது.';
  } else if (query.contains('breeding cycle') ||
      query.contains('estrus cycle')) {
    return 'பாசக்குழு சம்பந்தப்பட்ட காலங்கள் இருக்கின்றன.';
  } else if (query.contains('milk production')) {
    return 'சிறந்த பதிப்பு மென்மையாக இருக்கும்.';
  } else if (query.contains('egg production') ||
      query.contains('chicken egg')) {
    return 'வறுமான காலத்தில் மற்றும் அமைதியுடைய உயிரணுக்களை பராமரிப்பிடவும்.';
  } else if (query.contains('gestation period') ||
      query.contains('pregnancy')) {
    return 'இருப்பின் தரவை முன்னேறுதலுக்கும்.';
  } else if (query.contains('livestock breeding techniques')) {
    return 'உதவும் குடி வித்துக்கள்.';
  } else if (query.contains('sick animal care')) {
    return 'வளர்ச்சிதொறும் பதவி அமைந்தது.';
  } else {
    return 'மன்னிக்கவும், நான் உங்கள் கேள்வியை புரிந்துகொள்ளவில்லை.';
  }
}

// Responses in Telugu
String _getResponseInTelugu(String query) {
  if (query.contains('hello') ||
      query.contains('hi') ||
      query.contains('hey')) {
    return 'హలో! ఈ రోజు మీ పశువులు గురించి నేను ఎలా సహాయం చేయగలను?';
  } else if (query.contains('how are you')) {
    return 'నేను కేవలం ఒక బోట్ మాత్రమే, కానీ నేను ఇక్కడ సహాయం చేయడానికి ఉన్నాను! ఈ రోజు నేను ఎలా సహాయం చేయగలను?';
  } else if (query.contains('good morning')) {
    return 'శుభోదయం! ఈ రోజు మీ పశుపాలన గురించి నేను ఎలా సహాయం చేయగలను?';
  } else if (query.contains('good evening')) {
    return 'శుభ సాయంత్రం! ఈ రోజు మీ పశువులు గురించి నేను ఎలా సహాయం చేయగలను?';
  } else if (query.contains('bye') || query.contains('goodbye')) {
    return 'వెళ్లిపోతున్నాను! ఎప్పుడు అయినా అడగడానికి నేను ఇక్కడ ఉన్నాను!';
  } else if (query.contains('thank you') || query.contains('thanks')) {
    return 'స్వాగతం! మీకు ఏమైనా సహాయం కావాలంటే, నన్ను అడగండి.';
  } else if (query.contains('livestock') || query.contains('animals')) {
    return 'పశువుల నిర్వహణ ఒక ఆరోగ్యకరమైన ఫార్మ్ స్థాపించడానికి చాలా ముఖ్యం. అవి సరైన ఆశ్రయం, ఆహారం మరియు జాగ్రత్తలు కలిగి ఉండాలని నిర్ధారించండి.';
  } else if (query.contains('cow') || query.contains('cattle')) {
    return 'పశువులు సరైన నివాసం, సమతుల్య ఆహారం మరియు సాధారణ ఆరోగ్య పరీక్షలను అవసరం. అవి తాజా నీటిని పొందటానికి మరియు అతి కిరణాల నుండి రక్షించబడాలి.';
  } else if (query.contains('goat')) {
    return 'ఆటలు చాలా బలమైన పశువులు, కానీ వాటి నుంచి తిరిగి పోవడానికి సరైన నివాసం మరియు వెట్ల అవసరం. అవి నోటిలో నెమ్మదిగా మేతను ఆహారం అవసరం.';
  } else if (query.contains('chicken') ||
      query.contains('hen') ||
      query.contains('poultry')) {
    return 'కోళ్లు శుభ్రమైన, ఎండిన, శుభ్రమైన కూప్‌లో ఉండాలి. వాటికి ఎక్కువ ప్రదేశం ఇవ్వండి మరియు వాటిని సమతుల్య ఆహారంతో ఫీడ్ చేయండి.';
  } else if (query.contains('sheep')) {
    return 'ఆడులు సామాజిక పశువులు మరియు వాటిని సమూహాలలో ఉంచాలి. వాటికి మంచిపెద్ద కలివి మరియు తాజా నీటిని అందించండి.';
  } else if (query.contains('pig')) {
    return 'పంది క్లీన్ మరియు ఎండిన నివాసం కోసం చాలా ప్రదేశం అవసరం. వాటి ఆహారంలో ఫైబర్ మరియు పోషకాలు ఉండాలి.';
  } else if (query.contains('duck')) {
    return 'బాతులు శుభ్రమైన నీటిని తీసుకోడానికి మరియు తినడానికి అవసరం. వాటికి రాత్రి భద్రత కావాలి.';
  } else if (query.contains('horse') || query.contains('pony')) {
    return 'కళ్లు మరియు పోనీలు సరైన నివాసం, జాగ్రత్త మరియు సరైన ఆహారం అవసరం.';
  } else if (query.contains('rabbit')) {
    return 'దింపులు శుభ్రమైన, ఎండిన గది అవసరం. వాటికి సరైన జాగ్రత్త ఇవ్వండి.';
  } else if (query.contains('camel')) {
    return 'ఊధలు ఎడారి పశువులు, కాబట్టి వేడి నుంచి జాగ్రత్తగా ఉండాలి. వారికి చాలా నీరును ఇవ్వండి.';
  } else if (query.contains('llama') || query.contains('alpaca')) {
    return 'లామాలు మరియు ఆల్పాకాలు శుభ్రమైన, ఎండిన ప్రదేశంలో నివసించాలి.';
  } else if (query.contains('health')) {
    return 'మీ పశువులకు ఆరోగ్య పరీక్షలు చేయించుకోవాలి. వీలయినంత త్వరగా డాక్టర్‌ను సంప్రదించండి.';
  } else if (query.contains('breeding')) {
    return 'పశువులను ఉత్పత్తి చేయడంలో జాగ్రత్తగా ఉండండి. మగ మరియు ఆడ పశువులు ఆరోగ్యంగా ఉండాలి.';
  } else if (query.contains('milk')) {
    return 'పాలు ఇవ్వడంలో ఆరోగ్యకరమైన ఆహారం, మంచి నీరును ఇవ్వండి. రోజువారీ పాలన గొప్ప ఉత్పత్తికి ముఖ్యం.';
  } else if (query.contains('weight gain') || query.contains('weight loss')) {
    return 'బరువు పెరగడం లేదా తగ్గడం కోసం, పశువులకు మంచి ఆహారం ఇవ్వాలి. బరువు తగ్గడానికి ఆహారాన్ని తగ్గించి, ఆరోగ్య సమస్యలను జాగ్రత్తగా చూడు.';
  } else if (query.contains('feeding schedule')) {
    return 'ఆహారపు షెడ్యూల్ సవరణ అవసరం. పశువులకు సరైన సమయాలలో ఆహారం ఇవ్వడం ముఖ్యం.';
  } else if (query.contains('shearing')) {
    return 'పశువులపై జాగ్రత్త చేయాలి. జాగ్రత్తగా తలను తీసుకోవడం వాటి ఆరోగ్యానికి మంచిది.';
  } else if (query.contains('foot care') || query.contains('hooves')) {
    return 'పశువుల గమనం జాగ్రత్తగా పర్యవేక్షించడం, పుష్టి జాగ్రత్తలు తప్పనిసరిగా అవసరం.';
  } else if (query.contains('vaccination schedule')) {
    return 'పశువుల వ్యాక్సినేషన్ షెడ్యూల్ డాక్టర్‌తో సంప్రదించాలి.';
  } else if (query.contains('parasite control')) {
    return 'పశువులపై ప్యారాసైట్లపై నియంత్రణం అవసరం.';
  } else if (query.contains('pasture management')) {
    return 'గడ్డి నిర్వహణను జాగ్రత్తగా చేయండి. పశువులు బాగా పోషణను పొందగలిగే పచ్చికలు పెట్టండి.';
  } else if (query.contains('breeding cycle') ||
      query.contains('estrus cycle')) {
    return 'పశువుల ఉత్పత్తి సైకిల్స్ పరిమితులు చాలా ముఖ్యం. ';
  } else if (query.contains('milk production')) {
    return 'పాలు ఎక్కువుగా ఉత్పత్తి చేయడానికి, ఆహారంలో శక్తి ఇవ్వడం ముఖ్యం.';
  } else if (query.contains('egg production') ||
      query.contains('chicken egg')) {
    return 'కొద్ది నెలల తరువాత కోళ్లు ముడిపడి ఉత్పత్తి చేయగలవు. ';
  } else if (query.contains('gestation period') ||
      query.contains('pregnancy')) {
    return 'పశువులు గర్భధారణ సమయంలో సరైన ఆహారాన్ని మరియు విశ్రాంతిని అందించండి.';
  } else if (query.contains('livestock breeding techniques')) {
    return 'పశువుల ఉత్పత్తి చేయడానికి పద్ధతులు సరైనవి.';
  } else if (query.contains('sick animal care')) {
    return 'పశువులు అనారోగ్యంతో ఉంటే జాగ్రత్తలు తీసుకోవాలి.';
  } else if (query.contains('stress in animals')) {
    return 'పశువులు ఒత్తిడికి గురవుతున్నప్పుడు వాటిని జాగ్రత్తగా ఉంచండి.';
  } else if (query.contains('watering system')) {
    return 'పశువులకు తాజా నీటిని అందించండి. సమయం సమయానికీ నీటిని మార్చడం ముఖ్యం.';
  } else if (query.contains('fence maintenance')) {
    return 'పశువుల ప్రదేశానికి సరిగా వాడే కంచెలు వాటి పొరల వృద్ధి వల్ల.';
  } else if (query.contains('livestock identification')) {
    return 'పశువుల గుర్తింపు విలువైనది. ID లను తగిలించండి, జాగ్రత్తగా గుర్తించండి.';
  } else if (query.contains('livestock safety')) {
    return 'పశువుల భద్రత విషయంగా మార్పులు.';
  } else if (query.contains('predator control')) {
    return 'పాలకుల నియంత్రణ సాధ్యం.';
  } else if (query.contains('animal behavior')) {
    return 'పశువుల ప్రవర్తన విషయాలను జాగ్రత్తగా పర్యవేక్షించండి.';
  } else if (query.contains('fertility issues')) {
    return 'పశువుల సంచలన సమస్యలు త్వరగా పరిష్కరించండి.';
  } else if (query.contains('herd management')) {
    return 'పశువుల సమూహం నిర్వహణకి మంచి పద్ధతులను ఉపయోగించండి.';
  } else if (query.contains('heat stress')) {
    return 'ఉష్ణ ఒత్తిడి నివారించండి.';
  } else if (query.contains('lactation period')) {
    return 'పాలు ఇవ్వడం సమయాన్ని సరియైన ప్రక్రియ చేయండి.';
  } else if (query.contains('colostrum')) {
    return 'పశువుల మొదటి పాలును శుభ్రంగా ఇవ్వాలి.';
  } else if (query.contains('deworming schedule')) {
    return 'పశువులకు వారం 2 మార్గాలలో ప్రోసెస్ చేయండి.';
  } else if (query.contains('foot rot')) {
    return 'పరిమాణం, బాధను దృష్ట్యా వర్క్ తో సహాయం చేయగలదు.';
  } else {
    return 'క్షమించండి, నేను మీ ప్రశ్నను అర్థం చేసుకోలేదు.';
  }
}

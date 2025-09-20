import 'package:flutter/material.dart';

class DiseaseInfoScreen extends StatelessWidget {
  final List<Map<String, String>> diseases = [
    {
      'name': 'Not a Tomato Leaf',
      'description':
          'This image does not depict a tomato leaf. Identification might be inaccurate or irrelevant.',
      'signs':
          'Leaf shape, color, or structure does not match that of tomato plants.',
      'symptoms': 'None specific to tomato diseases.',
      'remedies':
          'No action needed. Ensure plant type is correctly identified.',
      'lifespan': 'Not applicable.',
      'treatmentTime': 'Not applicable.',
    },
    {
      'name': 'Leaf Mold',
      'description':
          'A fungal disease that thrives in warm, humid environments. Appears as yellow spots on the upper leaf surface and olive-green mold on the underside.',
      'signs': 'Yellowish spots on upper side, velvety mold beneath.',
      'symptoms': 'Reduced photosynthesis, leaf curling, defoliation.',
      'remedies':
          'Improve air circulation, apply fungicides like chlorothalonil or copper-based products.',
      'lifespan': '5-7 days without treatment before major leaf drop.',
      'treatmentTime':
          '2-3 days improvement with effective fungicide treatment.',
    },
    {
      'name': 'Septoria Leaf Spot',
      'description':
          'Caused by the fungus Septoria lycopersici. Produces circular spots with gray centers and dark borders.',
      'signs': 'Spots start on lower leaves and move upward.',
      'symptoms': 'Leaves turn yellow and die prematurely.',
      'remedies':
          'Use fungicides, remove infected foliage, practice crop rotation.',
      'lifespan': 'Up to 10 days without treatment before severe leaf loss.',
      'treatmentTime': '5 days recovery with proper fungicide.',
    },
    {
      'name': 'Target Spot',
      'description':
          'Fungal disease caused by Corynespora cassiicola. Produces circular lesions with concentric rings.',
      'signs': 'Dark, target-like concentric circles on leaves.',
      'symptoms': 'Can cause fruit drop and yield loss.',
      'remedies': 'Apply appropriate fungicides, improve airflow.',
      'lifespan': '5-8 days without treatment before significant damage.',
      'treatmentTime': '3-4 days response time with fungicides.',
    },
    {
      'name': 'Mosaic Virus',
      'description':
          'A viral disease spread by aphids. Causes mottled patterns of light and dark green on leaves.',
      'signs': 'Mottled, distorted, or curled leaves.',
      'symptoms': 'Stunted growth, leaf deformation, low fruit quality.',
      'remedies':
          'Remove infected plants, control aphids, use virus-resistant varieties.',
      'lifespan': 'No cure. Plant lifespan is reduced to about 2 weeks.',
      'treatmentTime': 'No effective cure, only prevention and containment.',
    },
    {
      'name': 'Healthy Leaf',
      'description':
          'Indicates a tomato leaf with no visible signs of disease or pest infestation.',
      'signs': 'Vibrant green color, firm texture.',
      'symptoms': 'None.',
      'remedies': 'Maintain proper nutrition, watering, and pest control.',
      'lifespan': 'Full lifespan.',
      'treatmentTime': 'Not applicable.',
    },
    {
      'name': 'Late Blight',
      'description':
          'Caused by the pathogen Phytophthora infestans. Devastating and rapidly spreading disease.',
      'signs': 'Dark, greasy spots on leaves, stems, and fruits.',
      'symptoms': 'Plant collapse, fruit rot.',
      'remedies':
          'Apply fungicides (chlorothalonil), destroy infected plants, use resistant varieties.',
      'lifespan': '3-5 days without treatment before total collapse.',
      'treatmentTime': '3 days response with immediate treatment.',
    },
    {
      'name': 'Early Blight',
      'description':
          'Caused by Alternaria solani. Forms concentric rings on lower leaves.',
      'signs': 'Brown spots with rings, yellowing around spots.',
      'symptoms': 'Premature leaf drop, yield reduction.',
      'remedies': 'Apply copper-based fungicides, crop rotation.',
      'lifespan': '7 days before significant leaf drop.',
      'treatmentTime': '3-4 days for visible recovery.',
    },
    {
      'name': 'Spider Mite',
      'description':
          'Tiny arachnids that suck sap from plant leaves, causing stippling and webbing.',
      'signs': 'Fine webs, yellow speckling on leaves.',
      'symptoms': 'Leaf drying, discoloration, drop.',
      'remedies': 'Use miticides, neem oil, and increase humidity.',
      'lifespan': '10 days to full leaf damage.',
      'treatmentTime': '5 days to control population.',
    },
    {
      'name': 'Bacterial Spot',
      'description':
          'Caused by Xanthomonas bacteria. Affects leaves, stems, and fruit.',
      'signs': 'Small, water-soaked spots that become necrotic.',
      'symptoms': 'Leaf yellowing and drop, fruit blemishes.',
      'remedies': 'Apply copper bactericides, remove infected parts.',
      'lifespan': '5 days to major foliage loss.',
      'treatmentTime': '3-4 days response with bactericides.',
    },
    {
      'name': 'Curl Virus',
      'description':
          'Caused by Tomato yellow leaf curl virus (TYLCV), spread by whiteflies.',
      'signs': 'Upward curling of leaves, stunted growth.',
      'symptoms': 'Low yield, small fruits, yellowing leaves.',
      'remedies':
          'Remove infected plants, control whiteflies, use virus-resistant varieties.',
      'lifespan': '2-3 weeks until complete stunting.',
      'treatmentTime': 'No cure, only control measures.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tomato Leaf Disease Info'),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: diseases.length,
        itemBuilder: (context, index) {
          final disease = diseases[index];
          return Card(
            elevation: 4,
            margin: EdgeInsets.all(12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ExpansionTile(
              title: Text(
                disease['name']!,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildSection('Description', disease['description']!),
                      buildSection('Signs', disease['signs']!),
                      buildSection('Symptoms', disease['symptoms']!),
                      buildSection('Remedies', disease['remedies']!),
                      buildSection(
                        'Lifespan Without Treatment',
                        disease['lifespan']!,
                      ),
                      buildSection(
                        'Effect with Treatment',
                        disease['treatmentTime']!,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: Colors.green,
            ),
          ),
          SizedBox(height: 4),
          Text(content, style: TextStyle(fontSize: 15)),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}

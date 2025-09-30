import 'package:flutter/material.dart';
import 'package:image_generator/feature/prompt/bloc/prompt_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreatePromptScreen extends StatefulWidget {
  const CreatePromptScreen({super.key});

  @override
  State<CreatePromptScreen> createState() => _CreatePromptScreenState();
}

class _CreatePromptScreenState extends State<CreatePromptScreen> {
  TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    // No need to add PromptInitialEvent here, handle in Bloc or on build
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PromptBloc()..add(PromptInitialEvent()),
      child: Scaffold(
        appBar: AppBar(title: Text('Generate Images'), centerTitle: true),
        body: BlocConsumer<PromptBloc, PromptState>(
          listener: (context, state) {},
          builder: (context, state) {
            switch (state.runtimeType) {
              case PromptGeneratingImageLoadState:
                return Center(child: CircularProgressIndicator());
              case PromptGeneratingImageErrorState:
                return Center(child: Text('Error Generating Image'));
              case PromptGeneratingImageSuccessState:
                final successState = state as PromptGeneratingImageSuccessState;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Container(
                        width: double.maxFinite,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: MemoryImage(successState.uint8list),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      height: 240,
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Enter Your Prompt",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          TextField(
                            controller: controller,
                            cursorColor: Colors.deepPurple,
                            decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Colors.deepPurple,
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            height: 48,
                            width: double.maxFinite,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                if (controller.text.isNotEmpty) {
                                  context.read<PromptBloc>().add(
                                    PromptEnteredEvent(prompt: controller.text),
                                  );
                                }
                              },
                              icon: Icon(Icons.generating_tokens),
                              label: Text("Generate"),
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all(
                                  Colors.deepPurple,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              default:
                // Show prompt input by default
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Container(
                        width: double.maxFinite,
                        color: Colors.grey[200],
                        child: Center(
                          child: Text(
                            "No image generated yet",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      height: 240,
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Enter Your Prompt",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          TextField(
                            controller: controller,
                            cursorColor: Colors.deepPurple,
                            decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Colors.deepPurple,
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            height: 48,
                            width: double.maxFinite,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                if (controller.text.isNotEmpty) {
                                  context.read<PromptBloc>().add(
                                    PromptEnteredEvent(prompt: controller.text),
                                  );
                                }
                              },
                              icon: Icon(Icons.generating_tokens),
                              label: Text("Generate"),
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all(
                                  Colors.deepPurple,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
            }
          },
        ),
      ),
    );
  }
}

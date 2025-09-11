import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamingpe/featurs/sms_screen/presentation/manager/sms_cubit.dart';

import '../../../injection_contanier.dart';

class SmsApiScreen extends StatelessWidget {
  const SmsApiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          SmsCubit(getSmsUseCase: sl(), sendSmsUseCase: sl())..getAllSmsData(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(title: const Text('Agent SMS Screen')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const Text('data'),
              // Dropdown menu to select mobile number
              BlocBuilder<SmsCubit, SmsState>(
                builder: (context, state) {
                  if (state is SmsLoadingState) {
                    return const CircularProgressIndicator(); // Show loading indicator while fetching data
                  }
                  if (state is GetPhonesListSuccess) {
                    return Column(
                      children: [
                        Text(
                          'Select a mobile number',
                          style: TextStyle(color: Colors.grey, fontSize: 12.sp),
                        ),
                        DropdownButtonFormField<String>(
                          dropdownColor: Colors.white,
                          hint: Text(
                            'Select a mobile number',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: Colors.black,
                            ),
                          ),
                          decoration: InputDecoration(
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black.withOpacity(.3),
                              ),
                            ),
                            focusedBorder: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black.withOpacity(.3),
                              ),
                            ),
                            border: UnderlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.black.withOpacity(.3),
                              ),
                            ),
                          ),
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              context.read<SmsCubit>().loadSmsData(newValue);
                            }
                          },
                          items: state.phoneList.map<DropdownMenuItem<String>>((
                            phone,
                          ) {
                            return DropdownMenuItem<String>(
                              value: phone,
                              child: Text(
                                phone,
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.black,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    );
                  }
                  if (state is SmsErrorState) {
                    return Column(
                      children: [
                        Text(
                          'Error: ${state.errorMessage}',
                          style: TextStyle(color: Colors.red, fontSize: 14.sp),
                        ),
                        const SizedBox(height: 20),
                      ],
                    );
                  }
                  return const SizedBox();
                },
              ),
              const SizedBox(height: 20),
              // ListView to display SMS messages
              Expanded(
                child: BlocBuilder<SmsCubit, SmsState>(
                  builder: (context, state) {
                    if (state is SmsLoadingState) {
                      // Show a loading indicator while data is being fetched
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state is SmsDataLoaded) {
                      if (state.smsList.isEmpty) {
                        return const Center(
                          child: Text('No messages to display'),
                        );
                      }
                      return ListView.builder(
                        itemCount: state.smsList.length,
                        itemBuilder: (context, index) {
                          return Card(
                            child: ListTile(
                              title: Text(
                                state.smsList[index].messageContent ??
                                    'No content',
                              ),
                            ),
                          );
                        },
                      );
                    }

                    if (state is SmsErrorState) {
                      return Center(
                        child: Text(
                          'Error: ${state.errorMessage}',
                          style: TextStyle(color: Colors.red),
                        ),
                      );
                    }

                    // Return a default state in case none of the above states are met
                    return const Center(child: Text('Unexpected State'));
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

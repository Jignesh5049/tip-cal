import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:utip/bloc/tip_cubit.dart';
import 'package:utip/bloc/tip_state.dart';
import 'package:utip/widgets/bill_amount_field.dart';
import 'package:utip/widgets/person_counter.dart';
import 'package:utip/widgets/tip_row.dart';
import 'package:utip/widgets/tip_slider.dart';
import 'package:utip/widgets/total_per_person.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TipCubit(),
      child: MaterialApp(
        title: 'UTip App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const UTip(),
      ),
    );
  }
}

class UTip extends StatelessWidget {
  const UTip({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TipCubit, TipState>(
      builder: (context, state) {
        final theme = Theme.of(context);
        final style = theme.textTheme.titleMedium!.copyWith(
          color: theme.colorScheme.onPrimary,
          fontWeight: FontWeight.bold,
        );
        return Scaffold(
          appBar: AppBar(
            title: const Text('UTip'),
          ),
          body: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TotalPerPerson(
                  theme: theme,
                  style: style,
                  total: state.totalPerPerson,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                        color: theme.colorScheme.primary,
                        width: 2,
                      ),
                    ),
                    child: Column(
                      children: [
                        BillAmountField(
                          billAmount: state.billTotal.toString(),
                          onChanged: (value) {
                            context.read<TipCubit>().setBillTotal(value);
                          },
                        ),
                        PersonCounter(
                          theme: theme,
                          personCount: state.personCount,
                          onDecrement: () {
                            context.read<TipCubit>().decrement();
                          },
                          onIncrement: () {
                            context.read<TipCubit>().increment();
                          },
                        ),
                        TipRow(theme: theme, totalTip: state.totalTip),
                        Text('${(state.tipPercentage * 100).round()}%'),
                        TipSlider(
                          tipPercentage: state.tipPercentage,
                          onChanged: (double value) {
                            context.read<TipCubit>().setTipPercentage(value);
                          },
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

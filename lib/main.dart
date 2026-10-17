import 'package:basketball_counter_app/cubit/counter_cubit.dart';
import 'package:basketball_counter_app/cubit/counter_stste.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(pointsCounter());
}

class pointsCounter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(),
      child: MaterialApp(debugShowCheckedModeBanner: false, home: HomePage()),
    );
  }
}

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);
  // int teampApoints = 0;
  // int teampBpoints = 0;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CounterCubit, CounterStste>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.orange,
            title: Text('Points Counter'),
          ),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            FittedBox(
                              child: Text(
                                'Team A',
                                style: TextStyle(fontSize: 32),
                              ),
                            ),
                            FittedBox(
                              child: Text(
                                '${BlocProvider.of<CounterCubit>(context).teamAPoints}',
                                style: TextStyle(fontSize: 100),
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.black,
                                minimumSize: Size(0, 45),
                                padding: EdgeInsets.symmetric(horizontal: 8),
                              ),
                              onPressed: () {
                                BlocProvider.of<CounterCubit>(context)
                                    .teamIncrement(buttonNumber: 1, team: 'A');
                              },
                              child: Text('Add 1 Point'),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.black,
                                minimumSize: Size(0, 45),
                                padding: EdgeInsets.symmetric(horizontal: 8),
                              ),
                               onPressed: () {
                                BlocProvider.of<CounterCubit>(context)
                                    .teamIncrement(buttonNumber: 2, team: 'A');
                              },
                              child: Text('Add 2 Point'),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.black,
                                minimumSize: Size(0, 45),
                                padding: EdgeInsets.symmetric(horizontal: 8),
                              ),
                               onPressed: () {
                                BlocProvider.of<CounterCubit>(context)
                                    .teamIncrement(buttonNumber: 3, team: 'A');
                              },
                              child: Text('Add 3 Point'),
                            ),
                          ],
                        ),
                      ),
                      VerticalDivider(
                        color: Colors.grey,
                        thickness: 1,
                        indent: 30,
                        endIndent: 30,
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            FittedBox(
                              child: Text(
                                'Team B',
                                style: TextStyle(fontSize: 32),
                              ),
                            ),
                            FittedBox(
                              child: Text(
                                 '${BlocProvider.of<CounterCubit>(context).teamBPoints}',
                                style: TextStyle(fontSize: 100),
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.black,
                                minimumSize: Size(0, 45),
                                padding: EdgeInsets.symmetric(horizontal: 8),
                              ),
                               onPressed: () {
                                BlocProvider.of<CounterCubit>(context)
                                    .teamIncrement(buttonNumber: 1, team: 'B');
                              },
                              child: Text('Add 1 Point'),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.black,
                                minimumSize: Size(0, 45),
                                padding: EdgeInsets.symmetric(horizontal: 8),
                              ),
                               onPressed: () {
                                BlocProvider.of<CounterCubit>(context)
                                    .teamIncrement(buttonNumber: 2, team: 'B');
                              },
                              child: Text('Add 2 Point'),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.black,
                                minimumSize: Size(0, 45),
                                padding: EdgeInsets.symmetric(horizontal: 8),
                              ),
                               onPressed: () {
                                BlocProvider.of<CounterCubit>(context)
                                    .teamIncrement(buttonNumber: 3, team: 'B');
                              },
                              child: Text('Add 3 Point'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: 16),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.black,
                      minimumSize: Size(250, 50),
                    ),
                    onPressed: () {},
                    child: Text(
                      'Reset',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
      listener: ((context, state) {
        // if (state is CounterAStste) {
        //   teampApoints = BlocProvider.of<CounterCubit>(context).teamAPoints;
        // } else {
        //   teampBpoints = BlocProvider.of<CounterCubit>(context).teamBPoints;
        // }
      }),
    );
  }
}

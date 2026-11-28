import 'dart:math'; // for random number
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'quote.dart';
import 'quotes_data.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final Random _random = Random();
  late Quote _currentQuote;

  @override
  void initState() {
    super.initState();

    // it chooses the random quote when app is open
    _currentQuote = quotesList[_random.nextInt(quotesList.length)];
  }

  // "New Quote" when button is pressed
  void _getNewQuote() {
    Quote newQuote;

    // it will find the quote that will be different from the first one
    do {
      newQuote = quotesList[_random.nextInt(quotesList.length)];
    } while (newQuote == _currentQuote);

    // setState tells the screen that the data is change so generate it again
    setState(() {
      _currentQuote = newQuote;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quote Generator')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // AnimatedSwitcher: from changing quote is will little bit fade
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              child: _buildQuoteCard(),
            ),
            const SizedBox(height: 40),

            // New Quote button (design is coming from  theme)
            ElevatedButton.icon(
              onPressed: _getNewQuote,
              icon: const Icon(Icons.refresh),
              label: const Text(
                'New Quote',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Quote  card is in another function so that the build is clear
  Widget _buildQuoteCard() {
    return Container(
      // key is important:
      // because from this the animatedSwitcher will know that quote is changed
      key: ValueKey(_currentQuote.text),
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.primaryDark],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.35),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          const Icon(
            Icons.format_quote_rounded,
            size: 48,
            color: Colors.white54,
          ),
          const SizedBox(height: 12),

          // Quotes text
          Text(
            _currentQuote.text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              height: 1.5,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),

          // Authors name
          Text(
            '- ${_currentQuote.author}',
            style: const TextStyle(
              fontSize: 16,
              fontStyle: FontStyle.italic,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}
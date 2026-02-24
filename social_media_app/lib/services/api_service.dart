import '../models/verse_model.dart';

class VerseApiService {
  Future<List<VersePost>> fetchVerses() async {
    await Future.delayed(const Duration(seconds: 1));

    return [
      VersePost(
        id: '1',
        userName: 'Faith Walker',
        userHandle: '@faith_walker',
        avatarUrl: 'https://i.pravatar.cc/150?img=1',
        verseReference: 'John 3:16',
        verseContent: 'For God so loved the world, that he gave his only Son, that whoever believes in him should not perish but have eternal life.',
        imageUrl: 'https://images.unsplash.com/photo-1518837695005-2083093ee35b?w=800', // Ocean/Sea
        likes: 1204,
        comments: 45,
      ),
      VersePost(
        id: '2',
        userName: 'Daily Hope',
        userHandle: '@daily_hope',
        avatarUrl: 'https://i.pravatar.cc/150?img=2',
        verseReference: 'Proverbs 3:5-6',
        verseContent: 'Trust in the Lord with all your heart, and do not lean on your own understanding.',
        imageUrl: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800', // Mountains/Sunrise
        likes: 890,
        comments: 22,
      ),
      VersePost(
        id: '3',
        userName: 'Worship Life',
        userHandle: '@worship_life',
        avatarUrl: 'https://i.pravatar.cc/150?img=3',
        verseReference: 'Psalm 23:1',
        verseContent: 'The Lord is my shepherd; I shall not want.',
        imageUrl: 'https://images.unsplash.com/photo-1500534623283-312aade485b7?w=800', // Green field/Nature
        likes: 3400,
        comments: 120,
      ),
      VersePost(
        id: '4',
        userName: 'Grace Notes',
        userHandle: '@grace_n',
        avatarUrl: 'https://i.pravatar.cc/150?img=5',
        verseReference: 'Romans 8:28',
        verseContent: 'And we know that for those who love God all things work together for good.',
        imageUrl: 'https://images.unsplash.com/photo-1518173946687-a4c036bc6c9d?w=800', // Sunset
        likes: 560,
        comments: 12,
      ),
      VersePost(
        id: '5',
        userName: 'Bible Wisdom',
        userHandle: '@bible_wisdom',
        avatarUrl: 'https://i.pravatar.cc/150?img=8',
        verseReference: 'Jeremiah 29:11',
        verseContent: 'For I know the plans I have for you, declares the Lord, plans to prosper you and not to harm you, plans to give you hope and a future.',
        imageUrl: 'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?w=800', // Sunrise/Field
        likes: 2100,
        comments: 88,
      ),
      VersePost(
        id: '6',
        userName: 'Spiritual Life',
        userHandle: '@spiritual_life',
        avatarUrl: 'https://i.pravatar.cc/150?img=9',
        verseReference: 'Philippians 4:13',
        verseContent: 'I can do all things through him who strengthens me.',
        imageUrl: 'https://images.unsplash.com/photo-1447752875215-b2761acb3c5d?w=800', // Forest/Nature
        likes: 1800,
        comments: 56,
      ),
    ];
  }
}
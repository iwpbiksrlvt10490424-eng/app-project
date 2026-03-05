import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/job.dart';

final jobRepositoryProvider = Provider<JobRepository>((_) => JobRepository());

class JobRepository {
  Future<List<Job>> fetchJobs() async {
    // サーバー通信を想定した擬似遅延
    await Future.delayed(const Duration(milliseconds: 900));
    return List.unmodifiable(_mockJobs);
  }

  static final List<Job> _mockJobs = [
    Job(
      id: '1',
      title: '居酒屋ホールスタッフ',
      place: '池袋',
      pay: 1200,
      category: '飲食',
      description:
          '人気居酒屋でホールスタッフを大募集！接客が好きな方、ぜひ来てください。\n\n'
          '【仕事内容】\n'
          '・お客様のご案内・注文取り・料理の提供\n'
          '・テーブルの片付け・清掃\n\n'
          '【こんな方に向いています】\n'
          '・接客が好きな方\n'
          '・明るく元気な方\n'
          '・未経験OK、丁寧に研修します',
      capacity: 3,
      appliedCount: 12,
      emoji: '🍺',
      tags: ['接客', 'ホール', '夜勤OK', '未経験OK'],
      date: '3/10 (月)',
      startTime: '18:00',
      endTime: '23:00',
    ),
    Job(
      id: '2',
      title: 'おしゃれカフェスタッフ',
      place: '渋谷',
      pay: 1150,
      category: '飲食',
      description:
          'インスタ映えで話題のカフェで一緒に働きましょう！\n\n'
          '【仕事内容】\n'
          '・ドリンク・フードの提供\n'
          '・レジ業務\n'
          '・店内清掃\n\n'
          'おしゃれな空間でお仕事しませんか？制服がかわいいと評判です。',
      capacity: 2,
      appliedCount: 8,
      emoji: '☕',
      tags: ['カフェ', '接客', 'ドリンク', '土日OK'],
      date: '3/11 (火)',
      startTime: '9:00',
      endTime: '17:00',
    ),
    Job(
      id: '3',
      title: 'イベントスタッフ（音楽フェス）',
      place: '新宿',
      pay: 1300,
      category: 'イベント',
      description:
          '大型音楽フェスのスタッフ募集！楽しみながら働ける最高のバイトです。\n\n'
          '【仕事内容】\n'
          '・入場者の誘導・チケット確認\n'
          '・会場設営・撤収\n'
          '・フードブースのサポート\n\n'
          '【特典】\n'
          '・フェス音楽を聴きながら仕事！\n'
          '・スタッフ弁当支給',
      capacity: 10,
      appliedCount: 35,
      emoji: '🎵',
      tags: ['イベント', '音楽', '屋外', '高時給'],
      date: '3/15 (土)',
      startTime: '10:00',
      endTime: '22:00',
    ),
    Job(
      id: '4',
      title: 'コンビニスタッフ',
      place: '品川',
      pay: 1100,
      category: '小売',
      description:
          '品川駅近くの大型コンビニでスタッフ募集！\n\n'
          '【仕事内容】\n'
          '・レジ業務\n'
          '・商品陳列・品出し\n'
          '・店内清掃\n\n'
          '駅チカで通勤便利。シフトは週1からOKです。',
      capacity: 4,
      appliedCount: 5,
      emoji: '🏪',
      tags: ['レジ', '品出し', '駅近', '週1〜'],
      date: '3/12 (水)',
      startTime: '7:00',
      endTime: '13:00',
    ),
    Job(
      id: '5',
      title: 'レストランキッチンスタッフ',
      place: '恵比寿',
      pay: 1250,
      category: '飲食',
      description:
          '恵比寿の人気イタリアンレストランでキッチンスタッフ募集！\n\n'
          '【仕事内容】\n'
          '・食材の下準備\n'
          '・調理のサポート\n'
          '・食洗器の操作・洗い物\n'
          '・厨房の清掃\n\n'
          '料理に興味のある方、歓迎します！シェフから学べるチャンスです。',
      capacity: 2,
      appliedCount: 7,
      emoji: '🍝',
      tags: ['キッチン', '調理補助', '経験者歓迎'],
      date: '3/13 (木)',
      startTime: '17:00',
      endTime: '23:00',
    ),
    Job(
      id: '6',
      title: 'アパレルショップスタッフ',
      place: '銀座',
      pay: 1200,
      category: '小売',
      description:
          '銀座の人気アパレルショップで販売スタッフ募集！\n\n'
          '【仕事内容】\n'
          '・接客・販売\n'
          '・商品の陳列・整理\n'
          '・在庫管理\n\n'
          'ファッションが好きな方、大歓迎！社員割引あり（30%OFF）。',
      capacity: 2,
      appliedCount: 15,
      emoji: '👗',
      tags: ['アパレル', '接客', 'ファッション', '社割あり'],
      date: '3/14 (金)',
      startTime: '11:00',
      endTime: '20:00',
    ),
    Job(
      id: '7',
      title: '撮影スタッフ（TV番組）',
      place: '六本木',
      pay: 1500,
      category: 'イベント',
      description:
          'テレビ番組の撮影をサポートするスタッフを募集！\n\n'
          '【仕事内容】\n'
          '・機材の運搬・セッティング\n'
          '・撮影現場でのサポート\n'
          '・雑用全般\n\n'
          '芸能・メディア業界に興味ある方にチャンス！有名人に会えるかも？',
      capacity: 3,
      appliedCount: 28,
      emoji: '🎬',
      tags: ['撮影', 'TV', 'エンタメ', '高時給'],
      date: '3/16 (日)',
      startTime: '8:00',
      endTime: '18:00',
    ),
    Job(
      id: '8',
      title: 'ウェディングスタッフ',
      place: '新宿',
      pay: 1400,
      category: 'イベント',
      description:
          '結婚式場での接客スタッフを募集！\n\n'
          '【仕事内容】\n'
          '・ゲストのご案内\n'
          '・料理・ドリンクのサービス\n'
          '・会場設営・撤収\n\n'
          '一生の大切な日を一緒に演出しましょう。スーツ・ドレス貸し出しあり。',
      capacity: 5,
      appliedCount: 18,
      emoji: '💍',
      tags: ['ウェディング', '接客', '高時給', '衣装貸出'],
      date: '3/21 (土)',
      startTime: '10:00',
      endTime: '19:00',
    ),
    Job(
      id: '9',
      title: 'ネイルサロン受付スタッフ',
      place: '表参道',
      pay: 1250,
      category: '美容',
      description:
          '表参道のおしゃれなネイルサロンで受付スタッフを募集！\n\n'
          '【仕事内容】\n'
          '・電話・LINE予約の受付\n'
          '・お客様のご案内\n'
          '・会計業務\n'
          '・サロン内の清掃\n\n'
          '美容に興味のある方必見！スタッフ割引でネイルができます。',
      capacity: 1,
      appliedCount: 22,
      emoji: '💅',
      tags: ['受付', '美容', '接客', 'スタッフ割引'],
      date: '3/17 (月)',
      startTime: '10:00',
      endTime: '19:00',
    ),
    Job(
      id: '10',
      title: 'ホテルフロントスタッフ',
      place: '新宿',
      pay: 1350,
      category: '宿泊',
      description:
          '新宿の国際ホテルでフロントスタッフ募集！\n\n'
          '【仕事内容】\n'
          '・チェックイン・チェックアウト対応\n'
          '・お客様からのお問い合わせ対応\n'
          '・電話応対\n\n'
          '語学力を活かしたい方歓迎！英語・中国語が使える環境です。',
      capacity: 2,
      appliedCount: 9,
      emoji: '🏨',
      tags: ['フロント', 'ホテル', '英語OK', '語学活用'],
      date: '3/18 (火)',
      startTime: '15:00',
      endTime: '23:00',
    ),
    Job(
      id: '11',
      title: '保育補助スタッフ',
      place: '目黒',
      pay: 1300,
      category: '福祉',
      description:
          '地域の保育園で保育補助スタッフを募集！\n\n'
          '【仕事内容】\n'
          '・子供たちの見守り・遊びのサポート\n'
          '・食事のお手伝い\n'
          '・お昼寝の見守り\n'
          '・保育士のサポート全般\n\n'
          '子供が大好きな方、保育士を目指している方歓迎！',
      capacity: 2,
      appliedCount: 11,
      emoji: '👶',
      tags: ['保育', '子供', '資格なしOK', '週2〜'],
      date: '3/19 (水)',
      startTime: '9:00',
      endTime: '14:00',
    ),
    Job(
      id: '12',
      title: 'フェスタフードブーススタッフ',
      place: 'お台場',
      pay: 1200,
      category: 'イベント',
      description:
          'お台場で開催される春フェスタのフードブーススタッフ募集！\n\n'
          '【仕事内容】\n'
          '・フード・ドリンクの販売\n'
          '・レジ業務\n'
          '・在庫管理\n\n'
          'お台場の景色を楽しみながらお仕事！スタッフ食事補助あり。',
      capacity: 8,
      appliedCount: 20,
      emoji: '🎪',
      tags: ['フード販売', 'イベント', '屋外', '食事補助'],
      date: '3/22 (日)',
      startTime: '10:00',
      endTime: '18:00',
    ),
    Job(
      id: '13',
      title: '試食・試飲販売スタッフ',
      place: '池袋',
      pay: 1100,
      category: '小売',
      description:
          'デパートでの試食・試飲販売スタッフ募集！\n\n'
          '【仕事内容】\n'
          '・商品の試食・試飲のご案内\n'
          '・商品説明・販売\n'
          '・売り場の整理整頓\n\n'
          '話し好きな方に最適！自社製品を無料でもらえることも。',
      capacity: 3,
      appliedCount: 6,
      emoji: '🍰',
      tags: ['試食販売', '接客', 'トーク力', '経験不問'],
      date: '3/20 (金)',
      startTime: '11:00',
      endTime: '19:00',
    ),
    Job(
      id: '14',
      title: 'スポーツジムスタッフ',
      place: '品川',
      pay: 1150,
      category: '小売',
      description:
          '品川の大型スポーツジムでスタッフ募集！\n\n'
          '【仕事内容】\n'
          '・フロント受付\n'
          '・会員様へのご案内\n'
          '・器具の管理・清掃\n\n'
          'ジムが好きな方、運動好きな方大歓迎！スタッフとして働きながらジムも使えます。',
      capacity: 2,
      appliedCount: 14,
      emoji: '💪',
      tags: ['フロント', 'ジム', 'スポーツ', 'スタッフ利用可'],
      date: '3/23 (月)',
      startTime: '6:00',
      endTime: '12:00',
    ),
    Job(
      id: '15',
      title: 'フォトスタジオスタッフ',
      place: '渋谷',
      pay: 1200,
      category: '美容',
      description:
          '渋谷のInstagramで話題のフォトスタジオでスタッフ募集！\n\n'
          '【仕事内容】\n'
          '・お客様のご案内・撮影サポート\n'
          '・小道具の管理\n'
          '・会計業務\n'
          '・SNS投稿のサポート\n\n'
          'SNS好きな方、写真好きな方大歓迎！',
      capacity: 2,
      appliedCount: 30,
      emoji: '📸',
      tags: ['写真', 'SNS', 'おしゃれ', '経験不問'],
      date: '3/24 (火)',
      startTime: '12:00',
      endTime: '20:00',
    ),
  ];
}

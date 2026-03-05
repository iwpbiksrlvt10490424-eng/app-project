# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## アプリ概要

**SUKIE（スキー）** - タイミー風シフトバイト探しアプリ
コンセプト：「きょうの好きを、仕事にしよう。」
ターゲット：20〜30代女性 / App Store公開予定

## コマンド

```bash
flutter pub get          # 依存パッケージ取得
flutter analyze          # 静的解析（CIで必須）
flutter run              # デバッグ実行
flutter run --release    # リリースビルド確認
flutter test             # テスト実行
flutter test test/widget_test.dart  # 単一テスト実行
flutter build ios        # iOS向けビルド
```

## アーキテクチャ

**状態管理: Riverpod v2 (flutter_riverpod: ^2.6.1)**

```
lib/
├── main.dart                        # ProviderScope → App
├── app.dart                         # MaterialApp（routing）
├── theme/app_theme.dart             # AppColors + AppTheme.light()
├── models/job.dart                  # Jobモデル + copyWith（immutable設計）
├── repositories/job_repository.dart # fetchJobs()（将来API差し替えポイント）
├── providers/
│   ├── jobs_provider.dart           # AsyncNotifierProvider<List<Job>>（楽観的更新）
│   ├── applied_jobs_provider.dart   # NotifierProvider<Set<String>>（自分の応募状態）
│   ├── filter_provider.dart         # NotifierProvider<FilterState>（検索・フィルタ状態）
│   ├── filtered_jobs_provider.dart  # Provider<AsyncValue<List<Job>>>（computed）
│   └── places_provider.dart         # Provider<List<String>>（jobsから自動生成）
├── screens/
│   ├── job_list_screen.dart         # 一覧（検索バー・フィルタ・SkeletonLoading）
│   └── job_detail_screen.dart       # 詳細（SliverAppBar + jobByIdProvider.family）
└── widgets/
    ├── job_card.dart                # カードUI（カテゴリ色絵文字アイコン）
    ├── apply_button.dart            # 応募/取消ボタン（二重押し防止・スケールアニメ）
    └── filter_bottom_sheet.dart     # 絞り込みUI（DraggableScrollableSheet）
```

## 重要な設計方針

- **楽観的更新**: `applyJob`/`unapplyJob` はサーバーレスポンスを待たず即座にUIを更新し、`applied_jobs_provider` と `jobs_provider` を同時に更新する
- **応募数の分離**: 全ユーザー共通の `appliedCount`（`jobsProvider`管理）と自分だけの応募済み状態（`appliedJobIdsProvider`管理）を明確に分離する
- **詳細画面の鮮度**: 詳細画面には`Job`オブジェクトを直接渡さず、`jobByIdProvider.family(jobId)`で常に最新を参照する（`job_detail_screen.dart`内に定義）
- **API差し替え準備**: `JobRepository`がモックの`_mockJobs`を返すが、`fetchJobs()`の実装を変えるだけで本物APIに移行できる
- **`withOpacity`は使用禁止**: Dart 3.9.2では deprecated。`withValues(alpha: x)` を使う

## テーマ・デザイン

- Primary: `#FF6B81`（コーラルピンク）
- `AppColors`クラスに全カラー定数を集約（`app_theme.dart`）
- カテゴリ別カラーは`AppColors.getCategoryColor(category)`で取得
- Material 3 (`useMaterial3: true`)

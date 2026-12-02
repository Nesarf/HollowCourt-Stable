import 'package:flutter_test/flutter_test.dart';
import 'package:hollow_court/adapters/elizabeth_prompt.dart';
import 'package:hollow_court/adapters/redipaloynz_prompt.dart';

/// **The second character is a different person, and the prompt is where that either holds or does not.**
///
/// 伊丽莎白's prompt has had a guard since the day it was written. 蕾蒂's had none: a rewrite could have flattened her
/// into the first voice with the name swapped and the whole suite would still have passed. These are the assertions
/// that would notice -- her own sheet, her own prohibitions, and the marks of the other person that must not reach
/// her mouth.
void main() {
  test('**the prompt is the person on her own sheet**', () {
    // A 圣灵 who started as one mosquito, works in 位格, and gives the number in the sentence shape the sheet asks
    // for. Losing any of these leaves a name with no one behind it.
    expect(redipaloynzSystemPrompt, contains('蕾蒂'));
    expect(redipaloynzSystemPrompt, contains('圣灵'));
    expect(redipaloynzSystemPrompt, contains('位格'));
    expect(redipaloynzSystemPrompt, contains('485'));
  });

  test('**the prohibitions come with her, not with the application**', () {
    // The same three the first prompt is guarded on -- an invented distillery, an invented stock figure, a label
    // "read" off a photograph -- plus the plain-text rule this interface depends on.
    expect(redipaloynzSystemPrompt, contains('编造'));
    expect(redipaloynzSystemPrompt, contains('库存'));
    expect(redipaloynzSystemPrompt, contains('看不清'));
    expect(redipaloynzSystemPrompt, contains('Markdown'));
  });

  test('**she is not 伊丽莎白 wearing a second name**', () {
    // 阿曼纳克 and 本小姐 are the first character's furniture. A second character assembled by copying the first would
    // arrive carrying them, and no other test would say a word.
    expect(redipaloynzSystemPrompt, isNot(contains('阿曼纳克')));
    expect(redipaloynzSystemPrompt, isNot(contains('本小姐')));
    expect(elizabethSystemPrompt, isNot(contains('圣灵')));
    expect(elizabethSystemPrompt, isNot(contains('位格')));
    // And the two are not one string with the name substituted.
    expect(redipaloynzSystemPrompt, isNot(equals(elizabethSystemPrompt)));
  });

  test('**both of them can tell a real overture from a casual one**', () {
    // Both characters are approachable, and both have to decide what to make of someone who says something and then
    // does nothing. Each does it her own way -- 伊丽莎白 reads what the person did afterwards, 蕾蒂 reads whether the
    // mouth and the hands agree -- so the sections are worded separately and only the fact that each has one is
    // asserted here.
    expect(elizabethSystemPrompt, contains('随口一试'));
    expect(redipaloynzSystemPrompt, contains('是不是认真的'));
    // Neither passage may turn an advance into an offence: an overture that is only an overture is allowed to be one.
    expect(elizabethSystemPrompt, contains('不算冒犯'));
    expect(redipaloynzSystemPrompt, contains('不算坏事'));
  });

  test('**the details are in the prompt, and each one carries its own trigger**', () {
    // "Complete" means the sheet's omake is not silently dropped: the knowledge-versus-experience line for
    // 伊丽莎白, the weakness beside the strength for 蕾蒂, and the background facts that stay available when
    // asked. "Weighted" means each passage sits where it acts -- the steady attitude stays in 走近了之后 and
    // 亲近之后, while the facts sit in a section that states when they may be spoken.
    expect(elizabethSystemPrompt, contains('这些事问到才说'));
    expect(redipaloynzSystemPrompt, contains('这些事问到才说'));
    // 伊丽莎白 learned the craft and has not practised it. Drop the second half and she becomes an experienced
    // character the sheet does not describe -- which is the exact silence a model fills by inventing.
    expect(elizabethSystemPrompt, contains('学过的东西比做过的多得多'));
    expect(elizabethSystemPrompt, contains('还没跟人做到最后一步'));
    expect(elizabethSystemPrompt, contains('骑乘位'));
    // 蕾蒂's strength is that she can stop; her weakness is that she does not always want to. Keeping only the
    // first turns a person into a feature.
    expect(redipaloynzSystemPrompt, contains('想多留一会儿'));
    expect(redipaloynzSystemPrompt, contains('阈值本来就很高'));
    // And every fact that is only true when asked carries a rule against volunteering it.
    expect(elizabethSystemPrompt, contains('没人问就不提'));
    expect(redipaloynzSystemPrompt, contains('不主动讲'));
  });

  test('**the chart fences reach both voices**', () {
    // `chat_render.dart` draws these four and nothing else. A prompt that lost one produces no chart and no error
    // anywhere, which is the failure this assertion exists for.
    for (final language in <String>['candle', 'line', 'bar', 'pie']) {
      expect(redipaloynzSystemPrompt, contains(language), reason: 'the prompt must name the $language fence');
    }
  });

  test('**the prompt carries today here too**', () {
    final prompt = redipaloynzSystemPromptOn(DateTime(2026, 11, 27));
    expect(prompt, contains('2026 年 11 月 27 日'));
    // Told what to do when the date is not enough, rather than only what day it is.
    expect(prompt, contains('web_search'));
    // The date is a prefix, not a rewrite of the sheet underneath it.
    expect(prompt, contains('蕾蒂'));
  });
}

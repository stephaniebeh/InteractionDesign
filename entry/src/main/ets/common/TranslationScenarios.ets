import { ContextVariant, ResponseVariant } from './MockData';

export interface TranslationScenario {
  id: string;
  shortTitle: string;
  speakerChinese: string;
  speakerEnglish: string;
  speakerNote: string;
  contexts: ContextVariant[];
}

function response(
  english: string,
  chinese: string,
  phonetic: string,
  toneLabel: string
): ResponseVariant {
  return { english, chinese, phonetic, toneLabel };
}

function context(
  label: string,
  explanation: string,
  contextualEnglish: string,
  responses: ResponseVariant[]
): ContextVariant {
  return { label, explanation, contextualEnglish, responses };
}

export class TranslationScenarios {
  static readonly SCENARIOS: TranslationScenario[] = [
    {
      id: 'scoops',
      shortTitle: 'How many scoops?',
      speakerChinese: '打几勺？',
      speakerEnglish: 'How many scoops?',
      speakerNote: 'Scoops of what? A direct translation is not enough.',
      contexts: [
        context('Canteen / Cafeteria', 'How many scoops of rice would you like?',
          'How many scoops of rice would you like?', [
            response('One scoop please', '一勺就行', 'yi shao jiu xing', 'Polite'),
            response('Two scoops', '两勺', 'liang shao', 'Casual'),
            response('Just a little', '少一点就好', 'shao yi dian jiu hao', 'Polite')
          ]),
        context('Pharmacy counter', 'How many spoonfuls should I prepare?',
          'How many spoonfuls should I prepare?', [
            response('One spoonful each time', '一次一勺', 'yi ci yi shao', 'Formal'),
            response('Two spoonfuls, please', '两勺，谢谢', 'liang shao, xie xie', 'Polite'),
            response('As the doctor instructed', '按医生说的量', 'an yi sheng shuo de liang', 'Formal')
          ]),
        context('Street food stall', 'The direct wording — unclear what is being scooped.',
          'How many scoops?', [
            response('Scoops of what?', '什么的几勺？', 'shen me de ji shao', 'Confused'),
            response('Sorry, I don\'t understand', '不好意思，我没听懂', 'bu hao yi si, wo mei ting dong', 'Polite'),
            response('Could you explain?', '你能说明一下吗？', 'ni neng shuo ming yi xia ma', 'Confused')
          ])
      ]
    },
    {
      id: 'invoice',
      shortTitle: 'Invoice?',
      speakerChinese: '要开发票吗？',
      speakerEnglish: 'Do you want an invoice?',
      speakerNote: 'Same words — very different paperwork depending on where you are.',
      contexts: [
        context('Restaurant', 'Do you need an official tax invoice?',
          'Do you need an official tax invoice?', [
            response('Personal invoice, please', '开个人的，谢谢', 'kai ge ren de, xie xie', 'Formal'),
            response('No invoice needed', '不需要发票', 'bu xu yao fa piao', 'Casual'),
            response('Is a receipt enough?', '收据可以吗？', 'shou ju ke yi ma', 'Polite')
          ]),
        context('Taxi', 'Would you like a receipt for reimbursement?',
          'Would you like a receipt for reimbursement?', [
            response('Yes please, for expenses', '要，报销用', 'yao, bao xiao yong', 'Formal'),
            response('No thanks', '不用了', 'bu yong le', 'Casual'),
            response('Just a simple receipt', '普通收据就行', 'pu tong shou ju jiu xing', 'Casual')
          ]),
        context('Office supply store', 'Should the invoice be issued under a company name?',
          'Should the invoice be issued under a company name?', [
            response('Company invoice, please', '开公司抬头', 'kai gong si tai tou', 'Formal'),
            response('Personal name is fine', '开个人名字就可以', 'kai ge ren ming zi jiu ke yi', 'Casual'),
            response('I\'ll email the details', '我发公司信息给你', 'wo fa gong si xin xi gei ni', 'Formal')
          ]),
        context('Retail store', 'The direct wording — a generic invoice question.',
          'Do you want an invoice?', [
            response('An invoice for what?', '什么的发票？', 'shen me de fa piao', 'Confused'),
            response('Yes — for this?', '要，是这个吗？', 'yao, shi zhe ge ma', 'Polite'),
            response('I\'m not sure I need one', '我不确定要不要', 'wo bu que ding yao bu yao', 'Confused')
          ])
      ]
    },
    {
      id: 'ladder',
      shortTitle: 'VPN or ladder?',
      speakerChinese: '你挂梯子了吗？',
      speakerEnglish: 'Did you hang a ladder?',
      speakerNote: 'The direct translation sounds absurd — context changes everything.',
      contexts: [
        context('Home / Online', 'Are you using a VPN?', 'Are you using a VPN?', [
          response('Yes, I\'m connected', '挂了，连着的', 'gua le, lian zhe de', 'Casual'),
          response('No, not right now', '没挂，现在没有', 'mei gua, xian zai mei you', 'Casual'),
          response('Yes — need help setting it up?', '挂了，要帮忙配置吗？', 'gua le, yao bang mang pei zhi ma', 'Polite')
        ]),
        context('Construction site', 'Did you hang a ladder?',
          'Did you hang a ladder?', [
            response('Already hung', '挂好了', 'gua hao le', 'Casual'),
            response('Not yet — doing it now', '还没有，马上挂', 'hai mei you, ma shang gua', 'Casual'),
            response('Hang a ladder? Where?', '挂梯子？在哪里？', 'gua ti zi? zai na li?', 'Confused')
          ])
      ]
    },
    {
      id: 'pigeon',
      shortTitle: 'Stood me up',
      speakerChinese: '他放我鸽子',
      speakerEnglish: 'He released my pigeon.',
      speakerNote: 'Literal translation is nonsense — this means he bailed on me.',
      contexts: [
        context('Café meetup', 'He stood me up. He bailed on me.', 'He stood me up.', [
          response('It\'s fine, I\'ll ask someone else', '没关系，我再约别人', 'mei guan xi, wo zai yue bie ren', 'Casual'),
          response('He always does this', '他老是这样', 'ta lao shi zhe yang', 'Casual'),
          response('I waited so long', '我等了好久', 'wo deng le hao jiu', 'Casual')
        ]),
        context('Bird market', 'He released my pigeon — taken at face value.',
          'He released my pigeon.', [
            response('Why would he do that?', '他为什么要这样？', 'ta wei shen me yao zhe yang', 'Confused'),
            response('Was it your pet?', '是你的宠物吗？', 'shi ni de chong wu ma', 'Polite'),
            response('We should find the bird', '得把鸽子找回来', 'dei ba ge zi zhao hui lai', 'Formal')
          ])
      ]
    },
    {
      id: 'fish',
      shortTitle: 'Slacking off',
      speakerChinese: '他在摸鱼',
      speakerEnglish: 'He\'s touching fish.',
      speakerNote: 'Literal translation is useless — he\'s wasting time at work.',
      contexts: [
        context('Office', 'He\'s slacking off. He\'s wasting time at work.',
          'He\'s slacking off at work.', [
            response('Stop slacking — back to work', '别摸了，赶紧干活', 'bie mo le, gan jin gan huo', 'Formal'),
            response('Yeah, I noticed too', '是啊，我也看到了', 'shi a, wo ye kan dao le', 'Casual'),
            response('Should we tell the manager?', '要不要告诉老板？', 'yao bu yao gao su lao ban', 'Polite')
          ]),
        context('Fish market', 'He\'s touching fish — taken at face value.',
          'He\'s touching fish.', [
            response('Why is he touching it?', '他为什么在摸鱼？', 'ta wei shen me zai mo yu', 'Confused'),
            response('Is he checking freshness?', '他在看新不新鲜吗？', 'ta zai kan xin bu xin xian ma', 'Casual'),
            response('That\'s the vendor\'s job', '那是摊主的事吧', 'na shi tan zhu de shi ba', 'Casual')
          ])
      ]
    },
    {
      id: 'melon',
      shortTitle: 'Melon or gossip?',
      speakerChinese: '吃瓜吗？',
      speakerEnglish: 'Want to eat melon?',
      speakerNote: 'Could be fruit — or internet slang for gossip.',
      contexts: [
        context('Hangout with friends', 'Want to hear the gossip?', 'Want to hear the gossip?', [
          response('What happened? Tell me', '什么瓜？快说', 'shen me gua? kuai shuo', 'Casual'),
          response('Oh I heard a bit already', '哦，我已经知道一点了', 'o, wo yi jing zhi dao yi dian le', 'Casual'),
          response('Not really interested', '不太想听', 'bu tai xiang ting', 'Casual')
        ]),
        context('Fruit stall', 'Want to eat melon?', 'Want to eat melon?', [
          response('A little please', '来一点', 'lai yi dian', 'Polite'),
          response('What melons do you have?', '有什么瓜？', 'you shen me gua', 'Casual'),
          response('No thanks, I\'m full', '不用了，我吃饱了', 'bu yong le, wo chi bao le', 'Polite')
        ])
      ]
    }
  ];

  static getCount(): number {
    return TranslationScenarios.SCENARIOS.length;
  }

  static getScenario(scenarioIndex: number): TranslationScenario {
    const scenarios = TranslationScenarios.SCENARIOS;
    const safeIndex = Math.max(0, Math.min(scenarioIndex, scenarios.length - 1));
    return scenarios[safeIndex];
  }

  static pickRandomIndex(): number {
    return Math.floor(Math.random() * TranslationScenarios.getCount());
  }

  /** Default demo scenario — VPN / 你挂梯子了吗？ */
  static getDefaultIndex(): number {
    const index = TranslationScenarios.SCENARIOS.findIndex(
      (scenario: TranslationScenario) => scenario.id === 'ladder'
    );
    return index >= 0 ? index : 0;
  }

  static nextIndex(currentIndex: number): number {
    return (currentIndex + 1) % TranslationScenarios.getCount();
  }

  static getContextVariant(scenarioIndex: number, contextIndex: number): ContextVariant {
    const contexts = TranslationScenarios.getScenario(scenarioIndex).contexts;
    const safeIndex = Math.max(0, Math.min(contextIndex, contexts.length - 1));
    return contexts[safeIndex];
  }

  static getResponseVariants(scenarioIndex: number, contextIndex: number): ResponseVariant[] {
    return TranslationScenarios.getContextVariant(scenarioIndex, contextIndex).responses;
  }

  static getResponseVariant(
    scenarioIndex: number,
    contextIndex: number,
    responseIndex: number
  ): ResponseVariant {
    const variants = TranslationScenarios.getResponseVariants(scenarioIndex, contextIndex);
    const safeIndex = Math.max(0, Math.min(responseIndex, variants.length - 1));
    return variants[safeIndex];
  }
}

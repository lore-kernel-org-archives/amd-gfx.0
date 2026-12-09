Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719AA606A32F
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 14:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xTxfpTd4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B4EA11231D;
	Wed,  9 Dec 2026 14:57:17 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012025.outbound.protection.outlook.com
 [40.107.200.25])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2B2111231D
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 14:57:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KBpAG0jbDH9F/Zk8H3VvERfFD/wZ26QcDntJ2Eqln8L/2fBdJ3KvbZ/JRra7xOJ1Pc2Uf8szuvsFQhVeJN9xf0K+q2qKU7VUjKbEDoAkP9I9q4oorwsY1ZmtFMFKkZqUH9RCGXbmJGrmlC45ojVVmAmn4c4YjgmQFtAFRH8Q94fZgLwLbaP3GCI4rwIWrkrdsOWMriRydjOa96c5LCwRmWSnu3FZj5soQVouHB+V3K3Xi3Zybpxc/xffBcEmJYD8qCQyJlmITd6IYnZeEKJn8HAP8AYVDWMlJBgFfyZnrbhT7TxraMfJAK3B3GzeGapCEWRLNM8EYTizD6eDPm6HaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=26R19X6+TuoNxAnqB1AuCCgNQYSJ9bcImWjhDnibJMw=;
 b=JiFA/49cguEYWriBqyp5ww5yGNnuqxWMbymUuGR+tglRd5/p3GQgCrWXVm75Nv+zAh3YymOHvDvlnoUGHHL6GOWZUJY/Ofk5IUaXLu7mtrASoDk8GggxMUdJq/Os2/hK1o+yssUPFx6aNd3ZqSA+HiCPbPyXyYK87hNeDm/HGOTifLkqoj33VnNn+y8j7+TRdFm30XKyAMXsfRVTIeuRatLx1CSrAeSbiGF/KkoIFa8MlJ9E8oJ0gQsmUwUc+Z+aaWHp0LAyD1ZEBsmdvoWiMfEJ+/s4InDDx4oxyrVCEnk216wDeNp0pJPkgleZW336dGaJTGF2jke6oYOAdbAvSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=26R19X6+TuoNxAnqB1AuCCgNQYSJ9bcImWjhDnibJMw=;
 b=xTxfpTd4ee6m2GTIcNeO6H5KMdyct1f+tUUyAxlurz1O1EhuTu/QaAPCOb4t3YaPk0ANbNcnNQuoT3DKn03S2wczK5XT80pVxrkdDK6WF92Kp2DzLDbGOExVCZlr6//a3iz6t3OyqxZjHlOps1zHQq4zXR0DUGRKaDO63g5lEhE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by SJ0PR12MB8613.namprd12.prod.outlook.com (2603:10b6:a03:44d::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 14:57:05 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 14:57:05 +0000
Message-ID: <ae4955f7-faf2-4706-9430-3df0e6be05f9@amd.com>
Date: Wed, 9 Dec 2026 20:27:00 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: add an apu sysfs file
To: Mario Limonciello <mario.limonciello@amd.com>,
 amd-gfx@lists.freedesktop.org
Cc: =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
References: <20261208-amd-staging-drm-next-v1-1-c69f7abdb413@amd.com>
 <09ec55d7-4cde-4e8c-a01d-09dbd3b77e58@amd.com>
 <12ef1706-b43f-4c93-b7d2-9e3978c18e18@amd.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <12ef1706-b43f-4c93-b7d2-9e3978c18e18@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0192.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b2::12) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|SJ0PR12MB8613:EE_
X-MS-Office365-Filtering-Correlation-Id: cfde5a16-b461-45e4-6f08-08df5604b067
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|11063799006|4143699003|6133799003|18002099003|22082099003|261021121427099003|261102123227099003|261026121527099003|56012099006|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: RTvL6Hhm0B++GOQNUfvRczXFOb+ArTMgHbjJy39di2iL4TSpMtie6lwcOKv3nYAsV9XNkId7A4IWNl0Nrz3uXeICsDteizn8WOutRmR37oTgAvRJnynSrWElbCwGePMOodWKOdYFDnfo+g9elmLWj4ZXBI6gPPuS/soo8oQYjuRugARzlkgvpUgRHWs41AQbbuw/ozgOh8Ormo2YqnNt6qpkBj5PJ1d9WkZTbTWHHrtB7jiyJjDNkX2OQIAIgjqznc8VsQApR9qVMBJVrBhmfDuy8NV1hwJReno5wilylTkYBKmfH3di/MQfPVRWk5aFaZYY4EJxTGDBWZewmiLA60gU+RmCoqyvXsNSGLHFS6f1VIF2AHmEjfevHqkTmUBnshWtV4nxM1dUvpFsDkjJmIhT1YzJXBoSN5DGsCzS6CIReND1tfkRNULw1Ed+aqVpKSy0rVKBh92Lkk0uPaM4BwbzK0PxQJ7M4tvomWkBvOjVe/dS6peXIVf/Kxp56PnLYdSs6RivvqpDOOcmsIZAv0m398pmLCRh8699YOfki661yY/8Xc3lkyP2XqOSe6+eVE9UOhsiVxKmceJanSG+pIaS+TUs5fpoGc1TxaXFEFDLNb48ASPb45DSIp1ShVKD
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261026121527099003)(56012099006)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SHJGQUZjbU5ydlAyRk1GUFU4NXJDanBlR1hjcXhxOGljTXFQUExWRyttTlox?=
 =?utf-8?B?aTQzNU8ySzl4cm5qUzlBR2JlWXArMzFuWDZOZ0lpNXBPbjdiZTFSS1FjZE9H?=
 =?utf-8?B?d2R2UFd4bmhZNWZDMEVJNVN2TFNhVDVHdlN4UUY4cGFPSVE0VjVhZzloVDgv?=
 =?utf-8?B?WE1Rdlh5MFptZEtrTXdqR294SFpueFVudEFEVDM5bmN3Wk5VcWRROVlhb203?=
 =?utf-8?B?a09URjdQbzlTWmNTQTBuUFFkNFBtWGJXaWdIVTE4emgvQVBWUHBYV0t6MTBE?=
 =?utf-8?B?bkxXWTlacHZtNnFRWDMvQ2EzV0dNTkVHN0ZwNTZ1STdUeENGYzd2aU1jQXB0?=
 =?utf-8?B?V1I3Qk9JMnpKYWx6Y2NlVExwYzlENzJaQ3hEZUVxb2trYjY0YWhTeXVJZnhn?=
 =?utf-8?B?bUJ4dW9nYnU1d3VZMnkxNEs0RFErWVFIcWlYTUR2VWhZbEN0cURrVHNxdmti?=
 =?utf-8?B?UWpJUW9lUnFRdWQ3a3N6SWVxZ01aazZlbzhsRi9PclAzT3ZvL0VxQy81ckQ4?=
 =?utf-8?B?VFZJR3ZQQzRscU1rRWgydEJUYmgwUzNQMFRSVVRSd1psblUycDhCM2hHK3d2?=
 =?utf-8?B?QzAvbEozL0J3SjhaMjYzeUVJeklPN2lHL1liazFLNFA1Zm8vZWVIWU1UUmpu?=
 =?utf-8?B?RGhuV3lPMkVweUtQcHJTY3prRkQyTjBNa3Y4OUVCTUV0QTcvY29pZUpJVzh2?=
 =?utf-8?B?ektGN3hNQ01DbGxabXBKdjNWdVZpc09tVHNpS1FackNHVzdYWmlUYVN6ZlNT?=
 =?utf-8?B?R1hPdkROR3NQbnRHNzZhT1RPOUc3TXhPNEJTVnNMUjZkZkhuK2t6SFdvUy9B?=
 =?utf-8?B?TWg4RE5BZGxtdGVDQ25SVjUwN01kQ0xCY2FPcTlWMzZQam1BWDJBTkl6dFJi?=
 =?utf-8?B?VWl6SVRTWXhTNmxaOU9vRWFhSUtlczg0cU00L2dMQWVxcnF5Z3pGa0FvQ3o3?=
 =?utf-8?B?cllKclZaaHpHTXZzczBLUDBPdW81YTlENnliRzZUbkh2NmlDUmdhb3FwQ2g1?=
 =?utf-8?B?eW5aZXNRZTZLOWJtVmlkQ0NwLzFhTmZ5MGlwK3lBUEt5cmd1cHJJNkFEWEZ2?=
 =?utf-8?B?dDRUOHJEdUkxZFVib2RRS0VyS1Z6SmVIM1Z6dWM5dGJQalN4UkFuaVZVbmFE?=
 =?utf-8?B?OVVmRThlazFqbk03YTdkUGlxajVZU0ZYY1NQbFhFSyt5c0ZMQ3Vwcm8zSklQ?=
 =?utf-8?B?cloyNDBqNUVUUTV3RGgySUJVay9ySnlxb2szeHNoNThKaWVNVW1iNDA3K1pX?=
 =?utf-8?B?OWtYaTdKMTNCWGl3NktYUFhaeEdmMzI3bU1FbnpIYzNyVkNyWG95d0wwSytk?=
 =?utf-8?B?QnUzbXVJRWUzUWpZblVqeHdqT21zRUFlWnpad0NRcjNPM0l6WUhtS0pMNWxt?=
 =?utf-8?B?N3gwRStVRkpKZDdoSzRRRjc5MG4xK2xrckVGR21JSlZUU1h2dFEzQUtZaGdJ?=
 =?utf-8?B?ZjM4WnJnK3R6RDVoaUdCdFhIc1RWcDJtWmxSSkJZMkpsUm1ndDZrbkVPalUr?=
 =?utf-8?B?MGV2d20vLzhDb2hUWVA3Z0M1VGpYSlcrYSszUitMYnVPQnJSckwvWWxIMVBp?=
 =?utf-8?B?T0tVNktIdWM3U1hGM3l6Y1ZtSUZUMTBQSVRZNHJUdW9EQ1BzV0x4b1ZMVG42?=
 =?utf-8?B?T0o1Sm1HODBobCtjaW84alU5MzBxTWg0cjRQS3lreG9lclZjNHh6L2gwOE53?=
 =?utf-8?B?N0svdkJDZWMwa1B2ZTVnL0dsWmIyU3FyZzZ6TW05dmJWNk1EVnBHSUdsMmJu?=
 =?utf-8?B?MkM5NzFqR2IwOUtPSHBJUEFBK20xakJhWjhaNEJ4cTczZmc3NEV6OTVkTUoy?=
 =?utf-8?B?SUxTT3h1RUE2aE9pQ1RIWVlLWkF5a1FOSWFXSXhHTFc1YXZzdGNlUGQ0U01W?=
 =?utf-8?B?cFROdTNGbUl1NDVpQStOdURTUkZJSmNWWXFJUm51SnBoaWZLeE1TbUpNOHFa?=
 =?utf-8?B?cVFlYnB2RTVtK3F0UHp2QVNISEl1ekNWVDFKMlp3aHprMSt4NWN3eWI1WWtr?=
 =?utf-8?B?cjZSc3ljOXA4SllCUlJnYVNlVVl5L0x2Vkp0RDN1MklZLytVNmpuUmEwVE9p?=
 =?utf-8?B?Uk1rRldXN0g2dUloQklkWGR4cW9aSTAvS0FRT1FyN1BTMTBoSWdncThqbjhi?=
 =?utf-8?B?U29LUmtEU0VnSWRUSWpsTW5NbWxwcHNwcjdJcWR2ejhQUmlUR2hrMytTS2ZZ?=
 =?utf-8?B?aVdBTVh5UHR2MnFReUdsc2lpQ2tsWHp2WS96Rm1McTBPTElkbnlBbXZQM2Fn?=
 =?utf-8?B?cGZDRWNXUUVyMlJEbHI5UENVMXN0azNNcW1nVS8zVlFhalY4cVd6VDhCVW9s?=
 =?utf-8?Q?woI9hoxEPfbRJu1XPS?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cfde5a16-b461-45e4-6f08-08df5604b067
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:57:05.1173 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gbwquGlaH44gNlSp1Nqdu69CwY57N2oso9+5YbssfjhFfUjN8qvYx8RVnjubahUx
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB8613
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 09-Dec-26 7:30 PM, Mario Limonciello wrote:
> 
> 
> On 12/9/26 04:44, Lazar, Lijo wrote:
>>
>>
>> On 09-Dec-26 3:38 AM, Mario Limonciello wrote:
>>> Scripting software currently has no direct way to tell whether an amdgpu
>>> device is an APU or a dGPU, and has to infer it from heuristics such as
>>> the presence of other sysfs files or PCI IDs.  Lower level software
>>> could use an IOCTL.
>>>
>>> Add a read-only apu file that reports 1 for an APU and 0 for a discrete
>>> GPU, and document it in the amdgpu driver-misc documentation.
>>
>> An indirect way is - for a discrete board, we keep a board_info 
>> attribute. That will be missing for APU
>>
>> https://github.com/torvalds/linux/blob/master/drivers/gpu/drm/amd/ 
>> amdgpu/amdgpu_device.c#L386
>>
> 
> Yeah; there's a variety of indirect ways.  Another is to look for 'rom' 
> file missing or not.
> 

This doesn't work always as discrete ones may not neccessarily enable 
ROM BAR always.

> I think if we don't do this patch we should at least document the way 
> that everyone should use.

Agree.

Thanks,
Lijo

> 
>> Thanks,
>> Lijo
>>
>>>
>>> Suggested-by: Krzysztof Wilczyński <kwilczynski@kernel.org>
>>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
>>> ---
>>>   Documentation/gpu/amdgpu/driver-misc.rst   |  6 ++++++
>>>   drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 +
>>>   drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 26 +++++++++++++++++++ 
>>> + ++++++
>>>   drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c    |  1 +
>>>   4 files changed, 34 insertions(+)
>>>
>>> diff --git a/Documentation/gpu/amdgpu/driver-misc.rst b/ 
>>> Documentation/ gpu/amdgpu/driver-misc.rst
>>> index e1a964c3add2a..b5648d96635f9 100644
>>> --- a/Documentation/gpu/amdgpu/driver-misc.rst
>>> +++ b/Documentation/gpu/amdgpu/driver-misc.rst
>>> @@ -50,6 +50,12 @@ board_info
>>>   .. kernel-doc:: drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>>>      :doc: board_info
>>> +apu
>>> +---
>>> +
>>> +.. kernel-doc:: drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>>> +   :doc: apu
>>> +
>>>   GPU Memory Usage Information
>>>   ============================
>>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/ 
>>> amd/amdgpu/amdgpu.h
>>> index 9d7fa1aa63a0b..5c0cae9fa86d0 100644
>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
>>> @@ -1357,6 +1357,7 @@ int amdgpu_in_reset(struct amdgpu_device *adev);
>>>   extern const struct attribute_group amdgpu_vram_mgr_attr_group;
>>>   extern const struct attribute_group amdgpu_gtt_mgr_attr_group;
>>>   extern const struct attribute_group amdgpu_flash_attr_group;
>>> +extern const struct attribute_group amdgpu_asic_type_attrs_group;
>>>   void amdgpu_set_init_level(struct amdgpu_device *adev,
>>>                  enum amdgpu_init_lvl_id lvl);
>>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/ 
>>> gpu/ drm/amd/amdgpu/amdgpu_device.c
>>> index 557292ea265f7..e7a9dded71c39 100644
>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
>>> @@ -372,6 +372,23 @@ static ssize_t 
>>> amdgpu_device_get_board_info(struct device *dev,
>>>   static DEVICE_ATTR(board_info, 0444, amdgpu_device_get_board_info, 
>>> NULL);
>>> +/**
>>> + * DOC: apu
>>> + *
>>> + * This is a read-only file that indicates whether the GPU is an APU
>>> + * (integrated GPU sharing system memory) or a discrete GPU. It returns
>>> + * 1 for an APU and 0 for a discrete GPU.
>>> + */
>>> +static ssize_t apu_show(struct device *dev,
>>> +               struct device_attribute *attr, char *buf)
>>> +{
>>> +    struct drm_device *ddev = dev_get_drvdata(dev);
>>> +    struct amdgpu_device *adev = drm_to_adev(ddev);
>>> +
>>> +    return sysfs_emit(buf, "%d\n", !!(adev->flags & AMD_IS_APU));
>>> +}
>>> +static DEVICE_ATTR_RO(apu);
>>> +
>>>   static struct attribute *amdgpu_board_attrs[] = {
>>>       &dev_attr_board_info.attr,
>>>       NULL,
>>> @@ -395,6 +412,15 @@ static const struct attribute_group 
>>> amdgpu_board_attrs_group = {
>>>       .is_visible = amdgpu_board_attrs_is_visible
>>>   };
>>> +static struct attribute *amdgpu_asic_type_attrs[] = {
>>> +    &dev_attr_apu.attr,
>>> +    NULL,
>>> +};
>>> +
>>> +const struct attribute_group amdgpu_asic_type_attrs_group = {
>>> +    .attrs = amdgpu_asic_type_attrs,
>>> +};
>>> +
>>>   /**
>>>    * DOC: uma/carveout_options
>>>    *
>>> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/ 
>>> drm/amd/amdgpu/amdgpu_drv.c
>>> index 60d1c194d8cff..df602b9bbdea8 100644
>>> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
>>> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
>>> @@ -3272,6 +3272,7 @@ static const struct attribute_group 
>>> *amdgpu_sysfs_groups[] = {
>>>       &amdgpu_vram_mgr_attr_group,
>>>       &amdgpu_gtt_mgr_attr_group,
>>>       &amdgpu_flash_attr_group,
>>> +    &amdgpu_asic_type_attrs_group,
>>>       NULL,
>>>   };
>>>
>>> ---
>>> base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
>>> change-id: 20261208-amd-staging-drm-next-6015a363c743
>>>
>>> Best regards,
>>> -- 
>>> Mario Limonciello <mario.limonciello@amd.com>
>>
> 


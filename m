Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408D5606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 09:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=F8qjWPqR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C318910F242;
	Fri, 25 Dec 2026 09:34:12 +0000 (UTC)
Received: from OS0P286CU010.outbound.protection.outlook.com
 (mail-japanwestazolkn19011008.outbound.protection.outlook.com [52.103.66.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63B3310E670;
 Thu, 24 Dec 2026 08:44:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pl8FJBdn7/XccrBoLsn0l/i74Ea0PMVpla0vklJoHC3q7oXhuHuDg37EvR+2h8nRho1aRg4LM6SCrMxIPmRB3lcQE5SuXC8wbowQHXKaKJW4lfO3AncC9LXglQFH5yFgCth38snmsJLl/kNDSE6vD438uPBx3k0O8cJHc7kBDBkPTaawtXGqpuFvDeFyKqf5a7bSjNutpEfejca5vBnlAUiOjeVD2QAoYaSChN3aiG33SfOD8zbsmhhd4pKmBqD9NBif16U7zdY2IcKhFR/kmFY1HCLP58Bfoq/Zlk2Sqv65dbcSH5pa69cdUNO2N3nKM7w+yc38ieakRWqhAQx/fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pjBmUBJdvMAqM4rnBrTox18mTYwgnia3SuUIL9uiwIs=;
 b=IhX19wpvKSdwLOPahc3DinFrbUTNA6f6xKRBwdFtsSEvQZZ4zKRoMBueCTcxr8NnMNYmEckempTueyiPCuPub7ITK+2NYM0aNXxWEN8bU/BHWNKNzd9GgTC4nfXkciSpx2OUGVrFUQXjHCxMo9N0AUXrm7xO4fZTjCPhQHnQPyrv4b0jf9T4oAPydg8fZ6VBJqAnr4njdh6n09vxP0oY1WPSlcOIf2UZF6KtxMacdmwrfz0Cc6ngYBjxAcmewZ76I+fL7R15AIPQsEytolBFLEsrGspQkUf76kU640XiNOMbXdNUygvZlZk+Gm2FOU4w2hKmlzgyw5Xg9B9QFAijug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pjBmUBJdvMAqM4rnBrTox18mTYwgnia3SuUIL9uiwIs=;
 b=F8qjWPqR4YX4ng5T7yQegddVLSQjLduDeX+XP/ZFNe3IDSYqrnfSgzK6FmUqgfD470IkJPMK90zQ3QTYuoOh6Jo5rxJV/Q4jc44wJJ2K/ukbJYzRqnliYZSnTBAGA7X5xrV8Vk6W+Yhym7Ul1xIwqE7XqapmB+xt2zOS+klpkIpS2kABnfpeI6OSOKjSRmomqvS225m3ovysgp6/7Be8uSHQWFlhs+57MxIG3lhLsbuk/YBteVTcnvR8Tzp/Ph4S3+FvCJwpcpnbTBWiQEtf437xt3M1y0PukUlYjXbo4w7mcuWRLpJ3mgS5ffpNOSI2+ll57tFFEQwK5etI3bRsbw==
Received: from TY3PR01MB11211.jpnprd01.prod.outlook.com
 (2603:1096:400:3d7::10) by TYRPR01MB16359.jpnprd01.prod.outlook.com
 (2603:1096:405:13c::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 08:44:28 +0000
Received: from TY3PR01MB11211.jpnprd01.prod.outlook.com
 ([fe80::44af:2318:1c1e:c122]) by TY3PR01MB11211.jpnprd01.prod.outlook.com
 ([fe80::44af:2318:1c1e:c122%5]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 08:44:28 +0000
Message-ID: <TY3PR01MB112119E102EA64E364B481D18FD26A@TY3PR01MB11211.jpnprd01.prod.outlook.com>
Date: Thu, 24 Dec 2026 16:44:26 +0800
User-Agent: Mozilla Thunderbird
To: amd-gfx@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>,
 dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/amdgpu: allow VCE suspend during GPU reset
Content-Language: en-US
From: Jiajun Li <fuwaki.me@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2P153CA0019.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:190::10) To TY3PR01MB11211.jpnprd01.prod.outlook.com
 (2603:1096:400:3d7::10)
X-Microsoft-Original-Message-ID: <7e93a134-600e-4866-987e-f3269111c3b2@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY3PR01MB11211:EE_|TYRPR01MB16359:EE_
X-MS-Office365-Filtering-Correlation-Id: 59c7531f-5130-42c1-3c41-08df619a1f20
X-MS-Exchange-SLBlob-MailProps: vuaKsetfIZn9IFDOZRHBr3PkJ6iE+FIkOi2gnClATN+a/hq5biE46w/+OtRg/7RG0wjUeIQfFQjATf4urUyNJoutc4lbbAiwJjfMAvAAiirLsdyjs+GmhNWOD9cw6KmGRqKMRj8o9XTjiqlt9grAj/NAAFUDwq19BjhKVelSOORL/xuayemrc5B/Vv8sc2SiQabUk7kUxcztdlsvAhbvhMbGW3fJXY8Tqq7mI50gibWUCf7x9CSE5PTpe0PNgWJzbjJeAVFVPtlROyav6FH7x4r6LmJBL+hcz8R+J0/r4hACsRSj+dp40ct5d9DQNkxBOrvGu7/VBFJb2TpYQLNmiOlO9AJnzyJ8OcOPppRhlzvRWh9l4cvGWzJ9LcaMfhMRqwE74zHGnWVIlBjp+fd46t18SVWRcWDNIS+/kanxOVn1C0fydeNDOYK+GprRnqYbGfS6X5LrmvK+QsCrvze0cmVL8pWoqtnCjgA963f7moe75riAGDHvMcf9zqvsY8r9wEv/AFYs/7Q3azXxFr4YeU+jF9zMWb1zBy8j5o1PcadVGclwLGsCDtO2RbAkivdOuPVl+IxYTl31qi00+qJBgBOFmVJgTE5NkX5v9HW30J1dHsftQYdgYYgltDV4cp9cOpu8QIvFo+j+F14Yv1ewCrpoTw/B5VQqNM5sYu3nbEeMMzTRkcKRl7bjJhhswA/B3nxXlKU3Hxd1dhgsKDN0H1NlUkHzXmTxd/8yBmICjsrmbnJVzFH4eFxKX+2g2nS36JBOPtHRMidvH1eCjpxuV+jpFpOLeRnEmzDvqstu4vIjlvEbrX5RoqkldilDMWUc
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|23021999003|25031999004|20031999006|5072599009|15080799012|24021099003|5062599005|25010399006|6090799003|41001999006|4140399003|39105399006|21061999006|24071999003|8060799015|19110799012|261223233016899003|3412199025|440099028|4302099013|1602099012|10035399007|40105399003|23121099006;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?VmhyeThFMkRXaGlEZjVXUFhOd3l2SlZKODVSTk9LRXNraCtIUm53UDZvYmE0?=
 =?utf-8?B?QW42ZU9kYzllRkErMzFOelJUR0dKbmIzWjFoUDVYZDZyVDM2THRsbVI2cE43?=
 =?utf-8?B?Q3BrY2dLd0NRUWt5Nlc1cHl6dEhUUVBZdHJhK2dRRXRBb0VRQmdoajJreWs5?=
 =?utf-8?B?QWRSZy9uM1NMSDFUKzdxdlRBQ3lQQkl4OHRmb2tQQ0VHb214MmluamcxTm5u?=
 =?utf-8?B?alJHTVNhVDZYS0RrOEtUdDgvaEVqRm80SVA4NmJqUDE4b1Mza3c4eVE2RHJh?=
 =?utf-8?B?L0U3TWhQUWdHUVN0RFdnNnZicFdoUzJJQk9MWjRhTU1pOXhqT2RheXZHem42?=
 =?utf-8?B?allEL3J6T29zZ0R1NlJvR1pnSTM0bEFVczBRWUVyTkE0Q0h6WVg1d3RKd0Nt?=
 =?utf-8?B?LzBZNHo0NkZsVGxWSzF4WlhWU3lrUFJwZ2FmMXhtZHZFL2E1T09kcktKYjlF?=
 =?utf-8?B?V0Y2Y1hRRHRIckwxOXNWSnM4WUl0NnprSCttYjAxN2JRelhpdmRhYTY3b1Q2?=
 =?utf-8?B?TlBEM0o3YzFJWXBaSnJ2QkZ5VW8wWWRXZ2EwS251bTZvOTQrUmZDUElrd1R5?=
 =?utf-8?B?TU1waVdPRnliaVJQNGJ3Tm44Sk9VaFRad1RRaGQxRVhNblBWVWc0Z1I3LzNW?=
 =?utf-8?B?cnB0dnVsV1gvK3Q0UnlIWG9CdWR2bnhMeUtFTlRkRVNYY3dhZVNKSFpXRUNG?=
 =?utf-8?B?bWFNZUlKTTNBUTJNT1YxRWxoVkNYaktyeHhuSytaMDh3NHkrQjV0aGFQM0I4?=
 =?utf-8?B?YUVlSUN4SDc1SDZiNm55UldhNnQ4YVRxMS8xeWdsNUIwcGl5cmR1NGNiRWxr?=
 =?utf-8?B?WnhmWXlEU24wcjZ0QnBTZzRuS2ZiemRNcGFkM3paOXhtNnJUWlpYM1NFSU1n?=
 =?utf-8?B?ZTY4dG8rdXVkeHBWRlNQMXRBeEhPVkR2TGFtWFR6OGwzS012dnJWSVNLVnpz?=
 =?utf-8?B?TUhaeE1lREExNG01VzlJN1pScUxQbmpsS3hGS1djWnV1TlNBa0JBZ2tLbnUz?=
 =?utf-8?B?d21NQTdGS1NqSWJ0TXdaY3dReUNLelNDaGNRZTdlQ24vTk9PM2hiNWR5eUhw?=
 =?utf-8?B?S1htZzVNRU84dkRMQVA2RHdwSWoyVjYwUUNUV09KTWRHenRnNG96Z2Z1ZTZV?=
 =?utf-8?B?ZEI4ZTJRekMwaW5OclU3Z0VnMlVEdmcyTG5UMGJiK2c1NkFqajJwMktNVk9p?=
 =?utf-8?B?QVVRVnAvOFFrVnVmZEJ6eFg3L0x4cXhsbGg1UEJ5TWR3NG91QnJ6bmMxV0M4?=
 =?utf-8?B?cThVR2Fzb0xRTERhcHY2QlZma3IvbnpjL0tMTkpRUjJCU3g3YXUyTjg3OXkv?=
 =?utf-8?B?dGVudlRhNlRONThISUlBWW1zWitYenpmMUt2eStCeSs4bWhlUlROOXExTmh1?=
 =?utf-8?B?WVVqMk1zSkpteWVWRVc2bWg4QkpjdnRoQkpCVFFTUVh5RVN1QzJHQ3BWVVRU?=
 =?utf-8?B?YzhBUFMrS0V0VVRWNXNKRTZUQWlxQjI2d2g4MmJtcS9OT3JnQ1NuaUJiOTFm?=
 =?utf-8?B?K3JWajlrNnl1ZkowRVFXc2pwdVR2SGs2TFpEeXQ5ak1uZzQwMktLQTRKazRp?=
 =?utf-8?B?aGFXeFM2RFdNWldTMGJ6NUFlakVqdnMrV3IvVWpET2EvQklkbDZWQUtSSk80?=
 =?utf-8?Q?hNft8gfzJbCE57Pa5lAZob0WVbihqIjHaynhchaGtT+w=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OWtMRDBwZTlud1dvZzF6MXlsVHUyMmhlM1JrbDF4MVl0b1oyZ0d5QmM5SnFK?=
 =?utf-8?B?NW5QTEpaZ3RaMi9wU2ExTnJYcmhvRkRZb0UwcTk5aUsvb1NkdTQybS90YWFQ?=
 =?utf-8?B?OWw0RmdEN3J1ZFErT2RMdmdZZysvY3dHMTArakJ1SFVQeDNyZTRQQkRKWWhB?=
 =?utf-8?B?anZqOWVsNnNvdXFibmRvbkxsWnh1ZG9wZzJDTWhzRFQ5d04razhiNU9OQVFH?=
 =?utf-8?B?V0txZFE2cVhoNnFoL29sSmJjRXJkMzFheXVqTEYzV0JLZkY2eXVUMzdMVXU0?=
 =?utf-8?B?VkdPaTJTeDdRd01NUDRIbWJrL2hvRFpPanptSjdnRm85SzRHZTZjdEFzeUlE?=
 =?utf-8?B?aW9BU1llV1d1MmlZWG9FUm5YNGdBSmdtVW5hbGpVcmwvcncyeTVOaTRJQmNw?=
 =?utf-8?B?NlhXYWI3bGxjU2NQZ2t3YTE0bmt2a1dvMHI1YmlZeDRQRGFJR3hDbDJEKzVC?=
 =?utf-8?B?cXdYcHdwYkZxdE9ESExpV2ZYNGpxekdPZHkycGJLUjNGdHgyMXhPSzhPQmE4?=
 =?utf-8?B?dXpNM0lGZWNFb3plRXRQYm01N2U2bW11QUJ3dDQyWlg3cUcwSFQ5YzkvbGNV?=
 =?utf-8?B?T2pRL2VpdzdnVzM0RE5OWS9VNnJmU1N5L2VjbDUyNTJITXZ2a3BCN2VvcWdL?=
 =?utf-8?B?SE1tVWRkVkNBai9qdkdJcjNIbSswRVhRM0k3aEt2QnJnZTUyeWp0bWY4WThl?=
 =?utf-8?B?enA4am42YkZteFRyS1FnN2pTMHFoNEZucWgxSUhiTDdaTnZBdWpUMFVVeDd2?=
 =?utf-8?B?dXRLSlVuNUQzZG4vazd0OUMyMEQwOTQ2Wm5jQ0F3Z09ybUR0TGNsSVZLTnBY?=
 =?utf-8?B?Q2hGWnFsNjRiUHVSVUhINlNDaGVPYm8rc3F1dXI2Z3NkckUvbkFCcW5lQlJY?=
 =?utf-8?B?UnUzZjNBcTRtbXF1UTVmY29qSUhzaXNwN1V1djZIR3lKaExlQ3djWHdxaytG?=
 =?utf-8?B?ZTN2QWt4eUd4THJRUnVVWjdjbnIra1VzcnRuTEtoSVE4b1JYamg0OXJ6bjMy?=
 =?utf-8?B?QXVtQ1hrcC8xcHh4Y1Vicjc5dTNnR0Zjayt4U0RvRVlhVENxcG10NXkzZEZn?=
 =?utf-8?B?TU42MjBDLzN5OWVraFNNOHJvR0RPQjhnSkJQUU82T1dwc2tTdHVQVVZ0dTNj?=
 =?utf-8?B?RXFTU0NER2xCNlFCOHp4Z0NSQ05wM0lGWjdEaUNnbWdENW8wTFVNK1h2WFNX?=
 =?utf-8?B?cm1zeGdkSDU2RGZlVkp4RUxCTWU2Smp2MGFlNlJFbTlFTTdLLzlxcnlGOEVW?=
 =?utf-8?B?aVdTbXdsNEJRellBN05vbGlNZis3aHQ2MG1DOXF5U0pydy9iZ2ExME1FLy9a?=
 =?utf-8?B?a3g2VmN3eXV6OUE5UHZwVGZuYVZucHZVejlQZTUrL1pPZk5RRHV6NXQ2c2Rw?=
 =?utf-8?B?S3M5TFlkbjhoa0I0alQySFYza2pPcnlLMzEwMWR5NitGS3lpWUNCK0xrS005?=
 =?utf-8?B?QTRiaUNaWmh6eG5ET3VqVzlxa1RnS3JucmJBSVI3Vk5GSjh4blM0Yk5rOTds?=
 =?utf-8?B?eHozRHRSWlFncEdaQjAwYXVLN3Q3NDZBVXQ2UUlsWE9TbGpFc1BidVpWQTFO?=
 =?utf-8?B?NFY4eXdrRC9KdGY3ZE5xd2R6YUh1MEN0MitCYmRyWWdTd0FjVTN4em1WdHVN?=
 =?utf-8?B?ZUdlb2gyZmF5OGI5dXpOc2pSWDhsNG5LemVBUlVHWlY0dVhMMTY3VUxYdVlM?=
 =?utf-8?B?K1g3cVlSS2ZmeUFkZGtoU2hCZ1BpT3dnNUVqbDROTFVEU3owRnVhNjhTTVJq?=
 =?utf-8?B?elZjWjd1eXd5bXBxc29mRlNVdTRhY2tsK3ptRUdVWTdsVXdlVUE1dHdpQUI1?=
 =?utf-8?B?TE0xVC95ZjJCcjlrY2Vkbzlmem9haW1XMFFxbDhnRlVRNlByOXVYK2tKQU1X?=
 =?utf-8?Q?mFGiRByYvjxYa?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 59c7531f-5130-42c1-3c41-08df619a1f20
X-MS-Exchange-CrossTenant-AuthSource: TY3PR01MB11211.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 08:44:28.7274 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB16359
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:34:04 +0000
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_vce_suspend() returns -EINVAL when a VCE session handle is open
because the driver cannot suspend a running encoding session.

The same callback runs during a GPU reset. Since commit 173360fe49c2
("drm/amd: Pass IP suspend errors up to callers"),
amdgpu_device_ip_suspend_phase2() stops at the first error instead of
ignoring it.

On Vega 10, phase 2 tries to suspend VCE first. The error prevents it
from suspending PSP, SMU, GFX and SDMA, leaving their status.hw flags
set. The ASIC reset still runs. The driver then skips PSP resume because
status.hw is still set, and SMU firmware loading fails:

  amdgpu: suspend of IP block <vce_v4_0> failed -22
  amdgpu: GPU pre asic reset failed with err, -22 for drm dev, 0000:0a:00.0
  amdgpu: BACO reset
  amdgpu: GPU reset succeeded, trying to resume
  amdgpu: VRAM is lost due to GPU reset!
  amdgpu: fw load failed
  amdgpu: smu firmware loading failed
  amdgpu: GPU reset end with ret = -22

The GPU remains unusable after the reset. An open session is enough to
trigger this; the encoder does not have to be submitting work.

An encoding session cannot survive a GPU reset that loses VRAM, so
there is no point in refusing suspend here. Return 0 during reset, but
keep returning -EINVAL on system suspend if a VCE session is open.

Tested on a Radeon RX Vega 56 (VCE 4.0) running amd-staging-drm-next at
e7b61e848adb, using ffmpeg with h264_vaapi and full GPU resets triggered
via the amdgpu_gpu_recover debugfs file. Without this patch, recovery
failed with -EINVAL in both runs: once while ffmpeg was encoding and
once with ffmpeg paused by SIGSTOP and the VCE session still open. With
this patch, four consecutive resets succeeded in a single boot (three
while encoding and one with ffmpeg stopped), and a new h264_vaapi encode
succeeded after each reset.

On the patched kernel, S3 suspend and resume worked when idle. With a
VCE session open, amdgpu still refused suspend with -EINVAL.

Fixes: 173360fe49c2 ("drm/amd: Pass IP suspend errors up to callers")
Cc: stable@vger.kernel.org # 6.19+
Signed-off-by: Jiajun Li <fuwaki.me@outlook.com>
---
Only VCE 4.0 was tested. amdgpu_vce_suspend() is shared by all VCE
generations.

I chose 6.19+ for stable based on a comparison of the v6.18 and v6.19
sources. I did not test a reset on either release.

This patch does not preserve the original encoding session. In all four
debugfs resets with the patch, the original ffmpeg process terminated
with SIGABRT (in the SIGSTOP case, after I sent SIGCONT). The driver
logged no errors when destroying VCE handles in any of these runs.

After amdgpu refused S3 suspend, a vce0 ring timeout triggered another
GPU reset. That reset also succeeded.

I also tested Aaron Dyck's RFC v2 [1] on the same base without this
patch. Recovery still failed with -EINVAL both while ffmpeg was encoding
and with ffmpeg stopped. The RFC handles the state left behind by a
failed recovery. This patch fixes one cause of that failure and does
not depend on the RFC.

[1] https://lore.kernel.org/all/20261218202232.1584120-1-aaron.p.dyck@gmail.com/

 drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c
index e2cdd5a46..b918bdab8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vce.c
@@ -308,6 +308,13 @@ int amdgpu_vce_suspend(struct amdgpu_device *adev)
 	if (adev->vce.vcpu_bo == NULL)
 		return 0;
 
+	/*
+	 * Active VCE encoding sessions cannot survive a GPU reset, so do not
+	 * block IP suspend during recovery.
+	 */
+	if (amdgpu_in_reset(adev))
+		return 0;
+
 	for (i = 0; i < AMDGPU_MAX_VCE_HANDLES; ++i)
 		if (atomic_read(&adev->vce.handles[i]))
 			break;

base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
-- 
2.56.1


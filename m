Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967D2606A682
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 17:15:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oyTarqLb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 398C910E7D3;
	Thu,  3 Dec 2026 17:15:27 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011060.outbound.protection.outlook.com [52.101.52.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47548112A3A
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 17:15:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ScfRtJnaX5joegmpKlobfebuGqrRf+z7Ldns48fohoJc5ZlU6vL3DygJ88zroS2mK4sPkIjlcjcljeezI/uFqZmiPE1dbN/6uQ/tPBrMklTkV3GOKIYzfaeLa2Or/9qFcMn03FMnm4/CuLGJK1ViMU0qSNRM9MTUpmPHYLJF1C/dPmJPFQUnMAIiI8cW3GwXK5gVoMWXUZfLQkoHkv1gBYrgLJAPt2yC0ij7xuGwaab7j4+J/XunalkTWrzJFBDl1Iv1IZX5moUF1Dq9peAtehkYeXkcIRux8+XpKQZ6q0AqL1R1NnirepCe+jbLvrkDTf0KjrhyCqD9WzD3Ptadew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kiL4AH0BidYImX3N7+/ZQJesM4n7C2pS0/7debtl3T8=;
 b=J9OjH0IhHWEW/X/0TqsnxCCXIy4JOlyXRI8hfnLYdzUwpf/PG9hbxj7WIxgNcENT9xqWIhsZxpFEb2PgJ08+TplOUs/5hr17aIxIA3ld44Gw1oznWyKRO8qmXrRNKFBOTuNz1C0H4P2vPm9tf7Qj47/cX334+nAwvecD/cnLRUi8WHNLxd8l/mdSIwtv7UzJdbwwUCpUx45I6gccUbGKdptiyD4AZFWNhbnw+HYyqIMfKxQJI1zCVFfLqR4z6YChE3eQP132dw+++9CQ9tBRom50kRqekeBxrYC1fGHq7I3xbXdD/24gM2Cohr8hSmIp4bWGAy089NKEQQGg2J8taA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kiL4AH0BidYImX3N7+/ZQJesM4n7C2pS0/7debtl3T8=;
 b=oyTarqLbXY4amTc2vcLS4kgCg4wur1HNRgsGwqhsb9aDjvv+fqVkQiIEYLEu5s3/ZfUGdDyJBaKaPkhXFn5brBn14//k3ENRoYE0Z2/obv8LljQmEwTmEXryOJYFYEYT18wZghB5GElnAqRaClQWjMyHWVqL9OfpLV2Hxe/Gbb0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from MW6PR12MB8705.namprd12.prod.outlook.com (2603:10b6:303:24c::18)
 by CH3PR12MB9315.namprd12.prod.outlook.com (2603:10b6:610:1cf::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:15:16 +0000
Received: from MW6PR12MB8705.namprd12.prod.outlook.com
 ([fe80::e75b:745c:ed13:f321]) by MW6PR12MB8705.namprd12.prod.outlook.com
 ([fe80::e75b:745c:ed13:f321%7]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 17:15:16 +0000
Message-ID: <b2498abe-bae1-49ff-a51f-27c739dcd752@amd.com>
Date: Thu, 3 Dec 2026 11:15:14 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/display: Add DP power-up delay quirk for LG
 SMARTGAME+ (32G810SA)
To: Oleksandr Mikriukov <mikriukov.oleksandr@gmail.com>,
 amd-gfx@lists.freedesktop.org, Fangzhi Zuo <jerry.zuo@amd.com>
References: <27f45723-ea21-4696-9aae-2ecdc47aa37e@gmail.com>
Content-Language: en-US
From: Alex Hung <alex.hung@amd.com>
Cc: Harry Wentland <Harry.Wentland@amd.com>
In-Reply-To: <27f45723-ea21-4696-9aae-2ecdc47aa37e@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4P223CA0013.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:303:80::18) To MW6PR12MB8705.namprd12.prod.outlook.com
 (2603:10b6:303:24c::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW6PR12MB8705:EE_|CH3PR12MB9315:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ef36abb-37d8-4a4f-3bb1-08df5160ff95
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: nLCthRDEPcQfQ2F/DxBPK99AS22miCzM9LBBaSnQoVY8Z1xo0sbp6seHNvfPB/V/C2XJaB4O3Z3eODrlBubRVUylTDxbwdo4WgC+X1je7FcVbuOgn5vQt53V16h0v5lyEU3uuee4diZhnUUcXv1CP/AKPduErliiDTrbE1cFsQxNtULwKy5Iq0fxXwgKbnVj/T9jz9mCFSPMmBJQcIytnHc0WkEWRTYg2CpjSKkiFvjJaorycrq6Nt9UKvKB0JW88XU4Elh/JtQxeFr/2aZ89EHoI8Ep73zngow+4PsPHgjudO6tFjFNQlaOf0VL+8YS18B6UHXpCweruG+weGKr3rjo9hGejskyW58WgqNvUYYNk2xjezKkMzekNKNDczx5moIOSVLWeRH/+UPVn0ZrkoOOBLv+N/lpWT883VZ4CtBUqNi9EXNkp9ZDOXfHmpoNzXCpRxVCgHtpXdi4S8Hxz+ryOEtxwaDToApashPGPVlk0I7FyVU3ro9fdyUk7ceoBX/1kvdKjbRKkbNVBiAFFUG2G8uAWFTywXWLYuqqsgqzf7s+xNdfNwHEuf6WX8C+oThQ41hy+ZHheyWt0dzY9KjP5tah7lNIPZz1cyjq4imrvsWiTqebltT00DHdK/gc
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW6PR12MB8705.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S254TmFNZ2hoT0tzWEVCV01iUCtvTHhLa3lNOUtDazUvNThyZnNwZE5jUFdU?=
 =?utf-8?B?NHFqT1RiemJOSURDZ1RnS2swODN6R1RMYUVhS25hK2hLcWV1azBwOCs3MjFG?=
 =?utf-8?B?OEl2bzMvWDhPM0lHdWZ6bmVSekdTeVFLczFzMk03UFFnVVViMFg0MG9IYjVX?=
 =?utf-8?B?TWNGU0VpaE15WXFSVGJXUmlXY2VrdkVRNk5VZWR0NkwzNEFLRXlFMU40Vllh?=
 =?utf-8?B?aUhjNk9ZbkZBeEFsanNmeWRDNnJ0L2dBZTRWWG5VQkJCNW00NlpIclVJa0Y1?=
 =?utf-8?B?eVFueDBGK05qcmZCT3MrVlh5cmZKN2xnb3JuM2w4RVlkUUFlVzdnM29UaWp6?=
 =?utf-8?B?NmxnOWRwZVJ4anZjYklVRkpXeHhuUllPekExV1YxVmF6TEZsRSsxbCt2ZnRu?=
 =?utf-8?B?eWNGZjBGVlNCMjdja1BLcENoN1VSTVNvWWYwN2dOblhmajUyeG8raVZWdFZG?=
 =?utf-8?B?cFB4TmdseUYrUkVvVHcrMHROSCtwM3JNOXd1YzJnVE95QjdyY2ZaREhyREE2?=
 =?utf-8?B?Y2thM3ZVdzZtajQ3TWp0c0IvYytOWlp1R1lLMkhOdXpjOXZadlB5c1NwNG9S?=
 =?utf-8?B?TkVoUTVaOEpsd0FZWndSdFpzNlNpZ1cya1NXbk5OQit4V2VMSDNqK3lUZVBt?=
 =?utf-8?B?WVlXeUNKZjdNcnYzK21uS1RhSmF4bjZSRFZoR2ZRQnM2aTc5emNzRlg5ZnRr?=
 =?utf-8?B?b0kvUTFQQlBRd1doYzk3T3JkQUVmcFFMaU9qK25MSjh6aGdzclpQa3dkdEZ4?=
 =?utf-8?B?aEt0c3RIYUJjZmRUcU9qcmNrSGlWYVV6dFg5QTdGY1lvOUlSL0pMczdkRGUz?=
 =?utf-8?B?aitCZmlMTllQUTMrRzQ5bmp3czZtYnllQUhLNnplWWNqZUsxM1FvOXF6SGx5?=
 =?utf-8?B?U1E0dDdTMllqV3ZwMDEyQlRyMjZ2WGhCWTJTV01abFdlZHpqUlFwMk1RbzZG?=
 =?utf-8?B?QUY5VmdQek1Ra1d4Z1FjeDJ1WTZBL3UwblFleWgxcXJubXJhWCtGNTlNZ1Yx?=
 =?utf-8?B?Tkt0VUt5bGtuRTlhSDM3bVVybDRHQ0ozYmJZYkx5YiswT3hhb2dScDZxN05H?=
 =?utf-8?B?dWVsOFFxdCsvUyt5V0dJY05CQjRMSm5FdFAxWVB6YzF3WElxSktYVTdzZkhw?=
 =?utf-8?B?QU5jM1B5VXp4dFYxR3c4TkNNcTRUN2tFMFZacnFCeEV5bktOVjdYa010ZnI3?=
 =?utf-8?B?dGRtTlh0ZWIxR1lDT3hDUjVBUXNOTlFCV0pjemlSb0ZpRVlJTTFPUWZYVkw2?=
 =?utf-8?B?eTcvM1FjQ29yc2ZkMGFvQ3oxNk5kK1BHV0pYV0k1T01jMnFZN2Y5cW5Na3d0?=
 =?utf-8?B?SlNuNTdiL1Z0NWY5aktwZ1dNY0FZMmV2alVNOUhkb2dLOTBNYWs5alR3dk9h?=
 =?utf-8?B?MkpTL1Z6VjRWb1JsTGZuS0V3bTl1Qmpnd3U0WjRFWGtKS2RNbWYweTJSQlFk?=
 =?utf-8?B?ZDJIempRR0YxcklNZm53czBQeWdxNkZSa2I2dzVCUURkeWkvRmpSMkdOc3FI?=
 =?utf-8?B?bFpNaXIyalJOOXEvclhZZGNFTUUyYlZ6OVR3elJlZjhHNmlySW5tSi9BUjdv?=
 =?utf-8?B?alZwMG5WWGhCYy82R1hjYTcyZzJBMG9xQVBqT0lLRlFGNEYvd3VKeFBGbmtN?=
 =?utf-8?B?bmR2QTZnRTZqb3BYMkRLemQvK3B2MHkrR0FTOVJBaFdZT3pjeWV5NENSL3Z6?=
 =?utf-8?B?VHlwZjZlRXRmeEdGcjJDakk4OXFJTytBSXlKQ0kxWVZxMDE1V2tUVXZrdHUw?=
 =?utf-8?B?SVZ0UG91aERCWVJwZFJ5U2RqaUdOTks4dU8vU093RWgxdXlMb2ltYWVZWXJO?=
 =?utf-8?B?MGVGL0VNeVh6K1NqSXhjTStGR0x0eXF6THpaTld0by9hbzFIN3lWYm4ydVp0?=
 =?utf-8?B?b0pkK1g2Y3lJNVp6U05aOWMzNUFCRktnYkJlYkNLQ0VlejMzUHk1MXE0SkJO?=
 =?utf-8?B?Y0s0cGVhRjhGTk54aFlLVHJ1NGw4NDdHd01jVnpUU1JSbnluekl3dDlQaXpa?=
 =?utf-8?B?QjlXYmlWdE9mRnFlQWpLcTEyeThhcUY5WkRwWTJXMEltdE8xSVBRemcvdGNs?=
 =?utf-8?B?QnhlNFlKbmdZY1ZMWDJyQXE1bGM3OE9VSVN5eTBtcGVhWkpNV2J3Q2t6MGNl?=
 =?utf-8?B?MU4rT0dsaEkyR3VOQ0RMbWdlN0lYY1ZIbUFJN0NhQW9CMkpNd0xxSjhmczhu?=
 =?utf-8?B?eGYvMk5oNmNhL3RPWlE4WnRUNDNYOG55WDRPQ3NFbnRnTTQzeWVxekIzREly?=
 =?utf-8?B?Mmh5WS9IVGhCL2JTN25OL2owUEFNbDNPVTByb2RqL0JpMEN0VVFvRFRTdzRP?=
 =?utf-8?Q?Az/PJ8x9HcIAVO37Hm?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ef36abb-37d8-4a4f-3bb1-08df5160ff95
X-MS-Exchange-CrossTenant-AuthSource: MW6PR12MB8705.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:15:15.8789 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U1nRSCgjujH7uHOCmk62soKTZ3NhKZtYan6d3TM1/ZmqhhRUPMndxhE/ov3siqpIaBqowlqliCPtf3DGeVtgGQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9315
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/23/26 13:21, Oleksandr Mikriukov wrote:
> [Some people who received this message don't often get email from mikriukov.oleksandr@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> (Resend: the first attempt was held for moderation because the sender
> was not subscribed to the list at that time.)
> 
> The LG 32G810SA-WB only starts answering AUX about 2 seconds after
> leaving D3.  With the default four 8b/10b link-training attempts
> (4 x 50 ms, ~1 s total) the driver gives up while the sink is still
> waking, logs "enabling link 1 failed: 15" and the compositor drops the
> output; the display then stays black after a DPMS wake until it is
> power-cycled on its own panel.
> 
> A second stream enable a moment later trains fine, so this is a timing
> race against the sink's wake-up latency.  The EDID quirk table already
> carries a multi-second delay for another panel, so reuse
> dc_panel_patch.dppowerup_delay for this sink.

dppowerup_delay quirk is new in this EDID quirk table.

> 
> Reported and diagnosed in:
> https://gitlab.freedesktop.org/drm/amd/-/work_items/6193
> 
> Signed-off-by: Oleksandr Mikriukov <mikriukov.oleksandr@gmail.com>
> ---
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
> @@ -112,2 +112,13 @@
>                  break;
> +       /* LG SMARTGAME+ (32G810SA-WB): the DP receiver answers AUX only
> +        * ~2 s after leaving D3; with four 8b/10b retries (~1 s) link
> +        * training gives up while the sink is still waking, the
> +        * connector is reported disconnected and the output stays black.
> +        */
> +       case drm_edid_encode_panel_id('G', 'S', 'M', 0x77dd):
Please use upper case 0x77DD

> +               drm_dbg_driver(dev,
> +                              "Add 2s DP power-up delay for panel id %X\n",
> +                              panel_id);
Above 3 lines can be merged into one line.
> +               edid_caps->panel_patch.dppowerup_delay = 2000;

The 2s delay runs on every training attempt and every modeset, not once 
on wake. It can add 2s on every link enable, and per attempt on retries. 
So this can add significant delay on boot or change of resolutions/ 
refresh rate, especially when retries occur. This should be noted in 
commit message.

> +               break;
>          /* Workaround for some monitors which does not work well with FAMS */


Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D023606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 15:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aVtTYWbm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 396B010E71C;
	Tue,  8 Dec 2026 15:14:50 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010041.outbound.protection.outlook.com [52.101.46.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A35E210E71C
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 15:14:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nZbSSdYORHiTjNJ5kSGW9itwi2eVDo9e8VgvTgNQEMWd+qsgH28KXsU8Pt0DpOSjG7+arO0jwLRX8p7Hm61e/o2PU29HTtnnSdoLobsy8USneflvRqSZ9V/lf0QKu6+1nQa2YoLwoEwPD/rkUzqF1a3BUQMKcUVgWnSSOX4XY6XaJmYRDHHhuGo+v4zJBebuGHJBRJhhJWujvfijK+0VBvjMi/rc/dD2Nrgc7jckjeM0QoioJSBn+2qKy0b47YbFo+kiaF65oIYirJuOV5Caxnyrku9Cco9dDHGus1jgiCSUwVYtNjlYQVpm3Sy8iP7mDMaQHTVge996XXcAZLK0oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sDpqKWBwmsvP0iM0oSM5PZUN2L+yzfq2x9ZmfOl3VMc=;
 b=KEFZQF724nVTBAZWo6oQTTG+nLFYvJPxYX+1kmpdjk2inAoi6SQYvl/vm662Rk/Zb8edRkHsw4B0NXylBaQczKOAO8Mnf6QN+io7n/eE/rYBana7FHx9TM38wnVm8DK9UBNLHmJAnBCejjev8f1TXnk276tPbfyvBR3fxvZp820THV88bVSgxwwAMKu1rN9dpkKkkVYDXa4B10arOWySqZ83ju9GHw97EA2vcw+SBmHBi0QqZ19EgtT0Yq8x02HXHyis4BMfvL5KHM7Eb3xeUpQi8eu1DJ2UKZGNL/MtFXgseLjuBYB1/x5KzkSdH0yKh5FaTUNVW53CnlV0mVSk+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sDpqKWBwmsvP0iM0oSM5PZUN2L+yzfq2x9ZmfOl3VMc=;
 b=aVtTYWbm5Rp8mnpMlGbIoaDcJ1yreVPH5lFijOmn1Uu6GpD9FddTVKCWfmcgGS/4QC8dj9OBvvyP8Mz1ZlZrh/cxCs8mOAnV/L3WMsA2AiVAjMJmU1VcgMmXAQXHCAmqmfkyJHhs/OdHCfyH/rxHe/E2vF5ER4Ho1Iw9baw/M8A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by CH0PR12MB8550.namprd12.prod.outlook.com (2603:10b6:610:192::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 15:04:45 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:04:44 +0000
Message-ID: <cec4738f-6ac0-45e5-93a8-b56e15f9298a@amd.com>
Date: Tue, 8 Dec 2026 20:34:26 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/pm: Use min/2 as deep sleep threshold
To: Alex Deucher <alexdeucher@gmail.com>
Cc: amd-gfx@lists.freedesktop.org, Hawking.Zhang@amd.com,
 Alexander.Deucher@amd.com, Asad.Kamal@amd.com, kevinyang.wang@amd.com
References: <20261123041850.2586764-1-lijo.lazar@amd.com>
 <CADnq5_MMf30bOooozqXTk6UXBv9opGxCJpZaYcff_Qh9Jim0bA@mail.gmail.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <CADnq5_MMf30bOooozqXTk6UXBv9opGxCJpZaYcff_Qh9Jim0bA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0008.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:174::15) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|CH0PR12MB8550:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d91c6a2-95ef-4d0f-d61e-08df553c9795
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|4143699003|11063799006|6133799003|18002099003|22082099003|261022105027099003|10067099003|56012099006|261021123027099003|261028144727099003|261022075727099003|261026140227099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: fJAF+YvilttiHMFNoyDL8PleRv29r4mIDDN3j4a7xQpteJZQOIaRCOOY6eyP72cM1UnoaERtYFoVzIVzVRgG5RgRsftpPdeRQSzt1KzSHaE4q+5SBvJiUR954jpSvWQiJ3XCVPPqtc7VXalnZoQIQkUBWjWS5Xdf+ikav+t2QAIt+DwhYa9oANZVxcjtsa02WEqIlJqYhaDyRLw6nPCcFyDc1uWlgyS//y+76HLzziQS0geywjJYaffJHjcC2urviyJzq+sIknmA0FhzVPhPlyjmLnLpMh/6iCYclO/cmO5L98+YZmT8J+oVsAPJpVx6To+Bn3Q0jXWefihgwIsMO8ecYy/IWJlM7aWNO+q09u8GIA2L+n+2KpKRp7HuyhOTDDAnsE5zioXbWD4DTcyhxZBg2HVzhQkCuXHLj33CRh+pujgIEQvaCKwQ9Jm4PxKlxHDvBywHBdHNBjlGe5ykGn9omOUgxY2jVfEvJwkQDifXlIvAc+1DssmkedN1AK2XZbRAdldizx3JpNfO+d8JUCV2gXR8OrzAX9LX8ZVB05lvVJ26G57Zs/q/9KWDV6/b8tNw+sUvp/YQlpStyBaxYDxmcKysXc7ds21LWzZujtEpQx/7N+gbbQ6MqeQRTtOxUWUG3wx2Cp2DHaMWECX4OVr8+e5w/5dx/FowGfFFuXQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261022105027099003)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YXdIb2Z3MjFjTFMxRVpWL3haUU1EUEVuYm81TGh4N0p5UHUwQ1psODVtdXlr?=
 =?utf-8?B?WWtXUFBQMHJueGZjNnpHQWhraEN4MXAwajk4dXI3ZEdnZkVRQ2tzZlkxb2hP?=
 =?utf-8?B?WUxacy9GNW53ZTdQaURsN1drQTcrcFJxWHNEYVYrUEFvbVZCWUd5VVpwNGVV?=
 =?utf-8?B?b0FxZk5NemFIN0MzVjZYbjFwOGEwR09CMlp0cEk2L2hIRkRueis4eXBSaERZ?=
 =?utf-8?B?bW9HQXFzamNYSWZua2tpY3VhdXoyVEZ6eFpsY0pjSjNTVmxTbGpIenJYVjJR?=
 =?utf-8?B?YlVOaGdhS09wamdWMHlqbVZzNmIvV25zR2ZXS0xCQjR1VGVVem1XTDhiM0hj?=
 =?utf-8?B?OFB6YVRBT0c0ZngvdkYyT3VZN0RzY0NhN29iYXBXeUM0VVZSd1JDdlpua0tU?=
 =?utf-8?B?WW5nQkZFbnVUUkNsekdQOU0vNEs0Q0lVUG91QU1KdWd6UXVsdFdVQjNicE5q?=
 =?utf-8?B?U0N6dWNacmYwM3YydzBvZ2tPc2w3NHluUjJxN2NjVVZxcEs3OVdKTGZvM2dW?=
 =?utf-8?B?U2k4aC9pRmJBcWMzUURjL3h6UklXT2NkaGUxZHpFNmFhQ0R3VE1FS3Q5cnRE?=
 =?utf-8?B?aUZaczNwVFVLdHROV3htY2RsaVNjSTFtTVZNRFBXY3g0OGg5d0pjTkZmMGNH?=
 =?utf-8?B?WXR0Znh0NmFtQ2VJTWFkUjQwY05WMHZnVGhLdURqaXhoU0ViTDB5ZTEzZE5s?=
 =?utf-8?B?a3dQd3hEd05naXNnODJyQzJsTFUxQXF5Qmxpbk9KVmZPR25KRllGVCtmbldt?=
 =?utf-8?B?YmppTTJBRVhJTzRPclBxM1d2dWs1Vm1makppQ2tmZmZmdGYvOWdUdWpoL1l1?=
 =?utf-8?B?N2ZHME9hZ3hqSHVwUDJteDFsUlU1Q1I3Tk0wQWpYdlFuR3ZUN3d3RE5UQlcz?=
 =?utf-8?B?L2R1STdLZm5xTFByTXM4aW9INVFBaHB0YXhjRnNsTHRpSDJUNkx6UHYzQmUr?=
 =?utf-8?B?QWlZTjZhQnZJcjNBNU9XMHNraVlMQ1laYzA1QnRMdGFoUzh3Y1hIc0NjcjRu?=
 =?utf-8?B?NVBZem9NeTRaSUdtMUtlRk50cDluU2hNUXJ4VVpWWlpuOHlWMHA4OFB0eVlK?=
 =?utf-8?B?bnBmVXRaMkN5eDQ5bXFMRWQ4dnc2R1kxOTgzdm5QNzVYUlV1ek91MjVHWUMr?=
 =?utf-8?B?dkY1YmZJYVJOTXJsdWlwclV3OGN4cWhiTDZOTHVYYWVsRFR2Rm1jbStPZkdU?=
 =?utf-8?B?aytIbVhjTml4Y05KRHdCQUtKUXkydnlqQlRYYU0rM0p2Ty8yUUhhVVU5WERB?=
 =?utf-8?B?bzJDeTRmSDRNLzdaT2YrNzR6bnB2eThyazdhSU12SHN6cHBPNmpaamdyMzh2?=
 =?utf-8?B?Y0twTWtNck1yZ0hxMytFZ0xscWlLZ1JncTFmVGM5anN5TU93T3RBMkFqaFpP?=
 =?utf-8?B?bEVqb2NnQmZ6TjBOK2d2TXA2ZjI3ZExNWi93Vm5sRVlRWVcyWUh1K0wwTC80?=
 =?utf-8?B?c1JYcFZtNG5jdDRpVmhFQlRHSzBTZit1VFI0R2czbUxuazBqSTRRT2syL3B6?=
 =?utf-8?B?SHFQNThXYk1XL25MNWxtWU91ZjhQaEFvNnF1ZGNGZWFPbmFNNjZDeTRwd3VW?=
 =?utf-8?B?Sjd5SHdUSzRwbk1jQVBlZ1Q2dUUybWRVazE0Uk9JOEFiUmlzQ2JIUVRtcU9L?=
 =?utf-8?B?QW1MR3RTdFRXcGpPMVEwRWxUZU5hcTN5NlltYVJYVWxBK1Q0dHQyRXVWTzRj?=
 =?utf-8?B?TzlmKzJMbzYxV040R09qYlhVcXljSHgzUm9lMzQ0REZwQzlzVnZUY1d1K3Na?=
 =?utf-8?B?WGtLOS9DMzhlcitqUmNFZnpQRHlIS0o4OVhvK0o0UzhCQ1NobnRieWhqdktl?=
 =?utf-8?B?UlpBWnR2MTE3all6VlFKN2RhbzMwVkEvMFYwSEtJd0gxYVFReFIyTWFJeDFY?=
 =?utf-8?B?UnZVNjhqQlRiTWw1TzY5WlN4NzE2OGVJSzdMMnFPc3hkODdLRDM0d2t0SWly?=
 =?utf-8?B?RUVjYWFwV0pvcjA0UkcwNTg3cTlLajk4SDZ3WE12TGcvWFVJRElmbEx4VnQx?=
 =?utf-8?B?WHNpN2dCRWlad1Fad3E4WVY5SVg5ZzkvT0I2SVBPNlFIako4YStZOFAxV1pC?=
 =?utf-8?B?RjA4eUQ5eTBjMVIrSXFTWHdxVDBFL2g0UjdVcnkrQTg5NENoeVBrcXN1UUdY?=
 =?utf-8?B?OURFeEtETXhFZFJpTmJNSjNxeFNwajhxMkFabGVaTzkyWEtlcVRDUXRBMWh3?=
 =?utf-8?B?SWlZM2pSaWQ0OFlUNWh2dXhrQno3Q2tKMWpaSEJnN24xRHlwVVd0dUsxOXpt?=
 =?utf-8?B?NXJqMWxyT3Jxbnl6VnRYWXB4SGxzM0VxMllGVTdLMTRlSnJYU2REdEdteS9I?=
 =?utf-8?Q?bgkFPNw08UQVK3JEwV?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d91c6a2-95ef-4d0f-d61e-08df553c9795
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:04:44.4184 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qUNcamjwhBV/+ziwMXDvnKeGbvJJ4Sh3uKjNbvMhYi1BQ722Sk0sWeq9xJwfr1aE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR12MB8550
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 07-Dec-26 9:47 PM, Alex Deucher wrote:
> On Mon, Nov 23, 2026 at 12:36 AM Lijo Lazar <lijo.lazar@amd.com> wrote:
>>
>> Deep sleep clock levels are lower than min clock/2. Report as deep sleep
>> level only if current clock is lower than half of min clock.
>>
>> Show current, min, max in ascending order for fine grained clock.
> 
> Presumably this is to avoid clocks that are actually the min, but may
> not be exactly the min due to slight differences in frequency?

Correct. The clock hover around min clock but doesn't go to deep sleep 
when CG is not enabled.

Thanks,
Lijo

> 
> Acked-by: Alex Deucher <alexander.deucher@amd.com>
> 
>>
>> Signed-off-by: Lijo Lazar <lijo.lazar@amd.com>
>> ---
>>   drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c | 26 ++++++++++++++++++++------
>>   1 file changed, 20 insertions(+), 6 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c b/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c
>> index 4b31c99ab7e9..b83ee7cf56e3 100644
>> --- a/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c
>> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c
>> @@ -1428,8 +1428,8 @@ int smu_cmn_print_dpm_clk_levels(struct smu_context *smu,
>>          min_clk = SMU_DPM_TABLE_MIN(dpm_table);
>>          max_clk = SMU_DPM_TABLE_MAX(dpm_table);
>>
>> -       /* A clock below DPM0 is reported as a special deep-sleep level. */
>> -       is_deep_sleep = cur_clk < min_clk;
>> +       /* Deep sleep threshold is half of the min clock */
>> +       is_deep_sleep = cur_clk < min_clk / 2;
>>          if (is_deep_sleep) {
>>                  size += sysfs_emit_at(buf, size, "S: %uMhz *\n", cur_clk);
>>                  level_index = 1;
>> @@ -1475,11 +1475,25 @@ int smu_cmn_print_dpm_clk_levels(struct smu_context *smu,
>>                          } else if (smu_cmn_freqs_match(cur_clk, max_clk)) {
>>                                  lvl = 1;
>>                          } else {
>> -                               /* NOTE: use index '1' to show current clock value */
>> -                               lvl = 1;
>>                                  count = 3;
>> -                               freq_values[1] = cur_clk;
>> -                               freq_values[2] = max_clk;
>> +                               /*
>> +                                * Current clock may lie outside [min, max].
>> +                                * Print values in ascending order.
>> +                                */
>> +                               if (cur_clk < min_clk) {
>> +                                       freq_values[0] = cur_clk;
>> +                                       freq_values[1] = min_clk;
>> +                                       freq_values[2] = max_clk;
>> +                                       lvl = 0;
>> +                               } else if (cur_clk > max_clk) {
>> +                                       freq_values[2] = cur_clk;
>> +                                       lvl = 2;
>> +                               } else {
>> +                                       freq_values[0] = min_clk;
>> +                                       freq_values[1] = cur_clk;
>> +                                       freq_values[2] = max_clk;
>> +                                       lvl = 1;
>> +                               }
>>                          }
>>                  }
>>
>> --
>> 2.49.0
>>


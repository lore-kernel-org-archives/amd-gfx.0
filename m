Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35394606A331
	for <amd-gfx@archiver.kernel.org>; Sat, 19 Dec 2026 06:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AQ00I+W/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50A0E10E2C0;
	Sat, 19 Dec 2026 06:21:49 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010020.outbound.protection.outlook.com [52.101.56.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19A2010E04C
 for <amd-gfx@lists.freedesktop.org>; Sat, 19 Dec 2026 06:21:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=meJ9NVoHKW63+cEy3XBiQvATujsXK69aKi5oEVIcuvdcThNRzV1e8XsEZYstKwcReFIX1bbaM6H8l8/MYwmqjS8E6+ypoPVQ7DVn8YTjtqKBmKJ/qA+ASGjn86x+6Y1Px4oyHVbmHDMKUuYNMmqZ4ywc5G/AiXDsmwwT9jQ2AYjitogHoSnByrM8L6cO2hnbw5XqDlxCAozwCAmn+YuR2beuAT6hjNLqRoGGpbmgp+o2oP5pBv0UxqDnUbncYV3opPCHU9mzKIwGr0/Pm2SGyBZ7MLYj2SdsP3zXm6UOGwN7E70V9B5MvKMBJc4qMuB2j5zayFqcw5rwwalaf9amUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dr9ZHykU7rzRn4YVWnU8aUBiQ+xEIKOAcqHur97DLv0=;
 b=kzpLA1IGRT7E7eHdqCJGCbfnZp5DlWfTyLgKlmHMqlxuqHXnIIrhb/dMS1MiNHJuJxVDzhzzE0vdWdD+C45EOMLF3+i5Gm+WUQ488oPqOwsAaqei9mZ3vBd8IDLrr0oOchNCoXHifE710lEF+BGowcMtVQmkl/fxby4mX+NUSaUYllZxmM2SAtPH70ADRnzk6w/K4boD9MIHiGBpIoUo6cKpdAPIOMjYwMdbAx9LNm7XNEswIec+uDODODOSCtWeYGOiU0MSzgvHaN8CaoT5vMbze3fRSNo6JAyii3+gFXl4OYCE6e7vTQ6eWevD9DJbh4x25An34rAeUIzW2iOueQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dr9ZHykU7rzRn4YVWnU8aUBiQ+xEIKOAcqHur97DLv0=;
 b=AQ00I+W/LT/REMSOSWYv5hGwIIH7zD/9p6zdxJvwp7UdWBdt9fLyt3zC38IolRJETGTFLWOroUATf81Y/PiJAj0YCrDGKXUY/IOcT+6FF/5IORRplb6kO1debtwEmH09pwCv5WiX0VaRtSpKQkfDFtHOTee8KUYUOQkwdlk32AM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS6PR12MB519164.namprd12.prod.outlook.com (2603:10b6:8:52b::17)
 by MW4PR12MB7357.namprd12.prod.outlook.com (2603:10b6:303:219::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Sat, 19 Dec
 2026 06:21:39 +0000
Received: from DS6PR12MB519164.namprd12.prod.outlook.com
 ([fe80::ef55:5b51:7ebf:9cc9]) by DS6PR12MB519164.namprd12.prod.outlook.com
 ([fe80::ef55:5b51:7ebf:9cc9%7]) with mapi id 15.21.0731.005; Sat, 19 Dec 2026
 06:21:39 +0000
Content-Type: multipart/alternative;
 boundary="------------MFjc0u09lMsWVM8BM09BAvKi"
Message-ID: <d87ffb9a-f34b-4953-a2de-564ffe735341@amd.com>
Date: Sat, 19 Dec 2026 11:51:33 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu/mes12: send MES limit_single_process change on
 the scheduler pipe
To: asmslayer <asmslayer@proton.me>, Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, Michael Chen <michael.chen@amd.com>
References: <20261218162808.817335-1-alexander.deucher@amd.com>
 <1mcGomS2HXM0TsguuHmZKSkGQLi4Vk2NBqcQarrStM3295pZLBCbkionDvXl6DoATltnE4fHO68BNy14ZZT7bcoxtx3qNAzjuwiAweYFC5Y=@proton.me>
Content-Language: en-US
From: SRINIVASAN SHANMUGAM <srinivasan.shanmugam@amd.com>
In-Reply-To: <1mcGomS2HXM0TsguuHmZKSkGQLi4Vk2NBqcQarrStM3295pZLBCbkionDvXl6DoATltnE4fHO68BNy14ZZT7bcoxtx3qNAzjuwiAweYFC5Y=@proton.me>
X-ClientProxiedBy: MA5PR01CA0256.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21c::14) To DS6PR12MB519164.namprd12.prod.outlook.com
 (2603:10b6:8:52b::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR12MB519164:EE_|MW4PR12MB7357:EE_
X-MS-Office365-Filtering-Correlation-Id: 43e58f6a-1f07-43ba-35a7-08df5d985747
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261009223027099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261022075727099003|261026121527099003|6133799003|11063799006|4143699003|8096899003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: hWw8++5pHoGgr+XvsBPjn60oZL1JBNnHwUlndseT2qnhyduCRRyJi3F/HuoXuxtDLgd/BZd8FBwUR2iPjWid3BlOIjWaB653spQodDXXZeHkuqdi8BV36gP0bdHznujm/CeP1HMyZ7X7BsEuLjO6j5fKQtv0/dTAQdBAAh4N5ASdwIVOx7tu7vAUVmDLmsQv8ZhvuNGj5o4QbEf6v7hDhdCcuD+Cq9nYuLCrgRKSSCctRTB2hO65u9i2UT641fYqxFJY0fPRNjVeAEQu/xc5aTNxv9fxL6beQjwHBpYVMEOdFU4/acxYJpVhZxAi1jSZm02Ysev9CYx2LmyWd2vBnptCtWAmitM1S+4nQZyek8kaXjufJkiYuVBpoy2yBPk7HRWSTpDUx376AIkaCsjuObUz/aB756Eff3AES+PLX5NgFowLqPXMTbdpv87VN43eMgBEK37HYTRmiKcrx/IY2YD1VlXVlczXIj1zD0aEVDHFJr/6OETK2o8sXXlw3p/64o+YQNMZZJ/DyGzbc/k2iL1Ojc55OZrMOj+4HeZeRhIXASJgFNaGSkVtdzxSs7NaegBlxZTxdTzdv6L5ncd61l0k0a1xo7Kj5pK62yklBP2ghvhaAXUM7A1IwskP97eDc3a+D8hhc4GR3adJmJejL6i6/V35qX8sXWL1pBQgqOA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR12MB519164.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261022075727099003)(261026121527099003)(6133799003)(11063799006)(4143699003)(8096899003)(56012099006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SEcraUF1S3piRlRHdWgzRFR3TVlPdU9ndjltTDFNOVRBb0gxL05NcU9vMEV6?=
 =?utf-8?B?YVB4MlY3Rm9vREhpd0NONDBDVjFPN0F2YndTcVJha0g0N3lMRHR2QTZnWDZG?=
 =?utf-8?B?cFM4TnY4V0tnRTlpd1VZMUFFZCtnQ1ZnQnRVVVdrRzZqcUM2eGxPL2JDT2Ry?=
 =?utf-8?B?NGhZNkpNd1B1MnFUQkVSTTZoMi9CbUZJQjRaL3lTM00vRDNWOUlEVWxCRDdF?=
 =?utf-8?B?THEybnRoM2VKaVpCTG1OZDJQaisxSVdPMmZ6SUdMNXFYVDJqakFGbTNjdGMy?=
 =?utf-8?B?T1JBdk5FWUwwYUxtK1poeUVtY25kWmFISVJKWnoxcUxhMmdTc0pXaDh6ZTJ5?=
 =?utf-8?B?OUVJTXNVamdGZ3ZPTTBYemxaeFMvTWdGTUxRYU9tSFA2bFhrWXhlLzhkbmlY?=
 =?utf-8?B?YUprT1g3NWpEb1AvY2tGY3hnUlVGRXA0VjkrNm15dEtOdXNkc05lbnhOaWsw?=
 =?utf-8?B?MUMreERFSWVwMFdwOGVqODgwT3lhZ1didmRveEpsSE1mYzNTWGhtSXhmTnBK?=
 =?utf-8?B?eWZFQm1NWjZvV0NTbEUyK3p4NGpHRWR6WlRqY0g1RlQzci9KR1NTTGFjR3Yz?=
 =?utf-8?B?dlhzandTcE5sK1FFMnJCbW9raXhEODh0dlpydWdPTldNSTRNcW00ZUI4aXdQ?=
 =?utf-8?B?cm03TzNOMHk1d29tZUx4ZkJjejNLamNhTzhIZGN5NmdUb3Y2dS9UdWtkcHhT?=
 =?utf-8?B?V0pYMVA1dXNPazlLRncwNWs1SFJDcnZkci9kTUcvMFVYQkEvUlJXZm1rbU9u?=
 =?utf-8?B?akdnanpLYmUvVnFmNTNPQndtSnMwVlZsZ2dVMnBIZThEVmt1bExsVGhEWjFu?=
 =?utf-8?B?dmtTUzdBMjFwMDYxemllNXd6Tk9sQm1VRzRabS9qOHIveENpNkJ3cHh3RHVr?=
 =?utf-8?B?c01uUWdnRzNYOWszREhjRmpiQW5OVGZNT01GR0dTb3lYUHpYV2k3Uy84V1oz?=
 =?utf-8?B?RUhpbTcyZTVsRzNzK1JYVnk1M1k0eVZBRlNHTVFmQldNRmJjZzJMYXowbkNu?=
 =?utf-8?B?ZkVFTTNPeUkzNGJaMTZ2dUhGaG9TZWJnMVNVQlM3cEFYMHlaVmJJMnY2WStm?=
 =?utf-8?B?eVJubFJaZERoaTZlQlB2blI3dHJ6NC9wWnVjaE9YcStRUGdxYVB4NU5zQmdj?=
 =?utf-8?B?QWs3V1psWkIzUlBPd0NVcUUwS0tTUkFFM3V4c1ljZ0hzclh3Q2VVNlBMSXpq?=
 =?utf-8?B?QncxdWJDaEVnQ2k3d2xLSGJTSGY2QXlhU2VDbWtVUnlCTWJEZnFRYk1XVXp0?=
 =?utf-8?B?bDNYZ0RtSW9nTjVyUzR4VTROVWVLNE94cXVFb3FVOW96T1FYV2Q3OGVSVFJa?=
 =?utf-8?B?QTloTEtxVnFlaGlIVXFYK2Z2cjBpZUhxNEVrVHNnZE5MZkNjdnBULzN0aGpX?=
 =?utf-8?B?VVlvOW14TVFIQ2hQMkNsQklMaVkvZlpTQnlXanZQMmJvSlBuM3BRU0hhdmZZ?=
 =?utf-8?B?djRXVlN0a29WWThRTUErRWErM1d1eG1OMENnR2JTaFgyOTVMejZMWVFjY2pk?=
 =?utf-8?B?S1hEZkdoRGMxczZoajhUemZXOXNIZ3Z0NDg2R2pOcTlpdGltYlRUNVFUQ21v?=
 =?utf-8?B?dzkrZlFvZHNjK3pZc3lQU2xDSFVGQnBMcmIvVnp1YjFiNHNoK0tqc0VQd2FJ?=
 =?utf-8?B?ZHQ4N1dVMEFGdmZMaVk1K0ZEelNMK2M2MmtsMXhlQ2dSUE1VS0JzMU91cGJX?=
 =?utf-8?B?aHhpcndoeUJXUkdmYnFTeUhNMk1XZHpENE1nODNsUHZLN3FGZ0VXRUVHc3cy?=
 =?utf-8?B?dDYvNG1jU2dZR1dLMlUzNm82OUhJU3RFVmNxSE1vNXhrL3VSWGcyMFBoRlNN?=
 =?utf-8?B?aHNJNFltK1RZdVRvZjFDZ09ybHFPdkUyRGZsUUozTkpOeW9veHBCbW9yTi9D?=
 =?utf-8?B?S0ZGeks1dTd6MVBUTnp6K0EvRTJ1L0FTWmI2c21LWVBzK3hXUE9CVVcxVlFW?=
 =?utf-8?B?SkpiVnhjZ0JLTUREbU0vYk5HQ25zZitWV3hpalNhWWlMajBYZUdzakdEa0tL?=
 =?utf-8?B?d0Rua2hJWHI3b0dzMTJrNzZWYml3aEJzK3lXNWFaNVdZcFB1NHZBUG9lQjBi?=
 =?utf-8?B?eUFMSzl0VjdaVGI3M3h4c1RFR05FM2dDK2xYSXpnRXpKWjk1UkVBaXpaTEFm?=
 =?utf-8?B?SEUvVEd0Ny9oc3VhaS9WaENOV1hHUExBS2xuQ1lhMTh6bXlwb3psMGR1bEFx?=
 =?utf-8?B?cy9nT291V0RCL1EzS21HbmJ1azAwNk9Xd1NOaEVxWWFPUGpudGU1U2ZUaWdQ?=
 =?utf-8?B?UFUrRWpKOGZFQnlCTlkyN0pJeE4yd0dkZU9qejdVZHp3NGc3eVR0Vnc4VERD?=
 =?utf-8?B?TUVaYU8yaGQvd2FhQWtDaEtYeFRmaStHZ2pTbjYwQm9mQmx3UitsUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43e58f6a-1f07-43ba-35a7-08df5d985747
X-MS-Exchange-CrossTenant-AuthSource: DS6PR12MB519164.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 06:21:39.1873 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kM0nX92pIo4IGFoyvdF69HQY5P1y/W7c9RDTmKderIH5htwIFtH9JDV0YpWgBfEnwsnIm2RvkZWt7VQrInPY2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7357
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------MFjc0u09lMsWVM8BM09BAvKi
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/18/2026 10:34 PM, asmslayer wrote:
> [Some people who received this message don't often get email fromasmslayer@proton.me. Learn why this is important athttps://aka.ms/LearnAboutSenderIdentification ]
>
> Hi Alex,
>
> Thanks for tracking this down and fixing it.
>
> If you send a v2 (sashiko-bot flagged a missing Fixes: tag), could you add a Reported-by line?
>
> Reported-by: Erenay Özkan<asmslayer@proton.me>
>
> The original report tosecurity@kernel.org and AMD PSIRT that led to
> this investigation was submitted on 2026-11-29.
>
> Thanks,
> Erenay
>
>
>
>
> Alex Deucher<alexander.deucher@amd.com>, 18 Aralık 2026 Cuma saat 10:28 ÖÖ tarihinde şunu yazdı:
>
>> MESAPI_MISC__CHANGE_CONFIG was submitted on the KIQ pipe. Force it to
>> AMDGPU_MES_SCHED_PIPE, which is the scheduler that enforces
>> limit_single_process.
>>
>> Cc:<asmslayer@proton.me>
>> Cc: Srinivasan Shanmugam<srinivasan.shanmugam@amd.com>
>> Cc: Michael Chen<michael.chen@amd.com>
>> Signed-off-by: Alex Deucher<alexander.deucher@amd.com>
>> ---
>>   drivers/gpu/drm/amd/amdgpu/mes_v12_0.c | 2 ++
>>   1 file changed, 2 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
>> index 311c4e3cf9825..5803b9b782709 100644
>> --- a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
>> +++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
>> @@ -999,6 +999,8 @@ static int mes_v12_0_misc_op(struct amdgpu_mes *mes,
>>                                MESAPI_MISC__CHANGE_CONFIG_OPTION_LIMIT_SINGLE_PROCESS;
>>                misc_pkt.change_config.option.bits.limit_single_process =
>>                                input->change_config.option.limit_single_process;
>> +             /* The scheduler pipe is the one that enforces this. */
>> +             pipe = AMDGPU_MES_SCHED_PIPE;

I checked mes_v12_0_misc_op() with 'enable_uni_mes' enabled, the driver 
sent the limit_single_process configuration packet to the KIQ pipe 
(AMDGPU_MES_KIQ_PIPE). Now with this the patch sends it to the correct 
scheduler pipe (AMDGPU_MES_SCHED_PIPE), that actually enforces the 
setting which is where the firmware one-process-at-a-time rule is 
enforced. with Fixes tag and Reported-by: added.

Reviewed-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>


--------------MFjc0u09lMsWVM8BM09BAvKi
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 12/18/2026 10:34 PM, asmslayer
      wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:1mcGomS2HXM0TsguuHmZKSkGQLi4Vk2NBqcQarrStM3295pZLBCbkionDvXl6DoATltnE4fHO68BNy14ZZT7bcoxtx3qNAzjuwiAweYFC5Y=@proton.me">
      <pre wrap="" class="moz-quote-pre">[Some people who received this message don't often get email from <a class="moz-txt-link-abbreviated" href="mailto:asmslayer@proton.me">asmslayer@proton.me</a>. Learn why this is important at <a class="moz-txt-link-freetext" href="https://aka.ms/LearnAboutSenderIdentification">https://aka.ms/LearnAboutSenderIdentification</a> ]

Hi Alex,

Thanks for tracking this down and fixing it.

If you send a v2 (sashiko-bot flagged a missing Fixes: tag), could you add a Reported-by line?

Reported-by: Erenay Özkan <a class="moz-txt-link-rfc2396E" href="mailto:asmslayer@proton.me">&lt;asmslayer@proton.me&gt;</a>

The original report to <a class="moz-txt-link-abbreviated" href="mailto:security@kernel.org">security@kernel.org</a> and AMD PSIRT that led to
this investigation was submitted on 2026-11-29.

Thanks,
Erenay




Alex Deucher <a class="moz-txt-link-rfc2396E" href="mailto:alexander.deucher@amd.com">&lt;alexander.deucher@amd.com&gt;</a>, 18 Aralık 2026 Cuma saat 10:28 ÖÖ tarihinde şunu yazdı:

</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre">MESAPI_MISC__CHANGE_CONFIG was submitted on the KIQ pipe. Force it to
AMDGPU_MES_SCHED_PIPE, which is the scheduler that enforces
limit_single_process.

Cc: <a class="moz-txt-link-rfc2396E" href="mailto:asmslayer@proton.me">&lt;asmslayer@proton.me&gt;</a>
Cc: Srinivasan Shanmugam <a class="moz-txt-link-rfc2396E" href="mailto:srinivasan.shanmugam@amd.com">&lt;srinivasan.shanmugam@amd.com&gt;</a>
Cc: Michael Chen <a class="moz-txt-link-rfc2396E" href="mailto:michael.chen@amd.com">&lt;michael.chen@amd.com&gt;</a>
Signed-off-by: Alex Deucher <a class="moz-txt-link-rfc2396E" href="mailto:alexander.deucher@amd.com">&lt;alexander.deucher@amd.com&gt;</a>
---
 drivers/gpu/drm/amd/amdgpu/mes_v12_0.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
index 311c4e3cf9825..5803b9b782709 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
@@ -999,6 +999,8 @@ static int mes_v12_0_misc_op(struct amdgpu_mes *mes,
                              MESAPI_MISC__CHANGE_CONFIG_OPTION_LIMIT_SINGLE_PROCESS;
              misc_pkt.change_config.option.bits.limit_single_process =
                              input-&gt;change_config.option.limit_single_process;
+             /* The scheduler pipe is the one that enforces this. */
+             pipe = AMDGPU_MES_SCHED_PIPE;</pre>
      </blockquote>
    </blockquote>
    <p><span style="color: rgb(0, 0, 0); font-family: -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, Roboto, Helvetica, Arial, sans-serif, &quot;Apple Color Emoji&quot;, &quot;Segoe UI Emoji&quot;; font-size: 16px; font-style: italic; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; background-color: rgb(248, 249, 250); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;">I
        checked mes_v12_0_misc_op() with 'enable_uni_mes' enabled, the
        driver sent the limit_single_process configuration packet to the
        KIQ pipe (AMDGPU_MES_KIQ_PIPE). Now with this the patch sends it
        to the correct scheduler pipe (AMDGPU_MES_SCHED_PIPE), that
        actually enforces the setting which is where the firmware&nbsp;
        one-process-at-a-time rule is enforced. with Fixes tag and
        Reported-by: added.</span></p>
    <p><span style="color: rgb(0, 0, 0); font-family: -apple-system, BlinkMacSystemFont, &quot;Segoe UI&quot;, Roboto, Helvetica, Arial, sans-serif, &quot;Apple Color Emoji&quot;, &quot;Segoe UI Emoji&quot;; font-size: 16px; font-style: italic; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; background-color: rgb(248, 249, 250); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;">Reviewed-by:
        Srinivasan Shanmugam <a class="moz-txt-link-rfc2396E" href="mailto:srinivasan.shanmugam@amd.com">&lt;srinivasan.shanmugam@amd.com&gt;</a></span></p>
    <p><span style="color: rgb(0, 0, 0); font-family: -apple-system, BlinkMacSystemFont, Segoe UI, Roboto, Helvetica, Arial, sans-serif, Apple Color Emoji, Segoe UI Emoji; font-size: 16px; font-style: italic; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; text-align: start; text-indent: 0px; text-transform: none; word-spacing: 0px; -webkit-text-stroke-width: 0px; white-space: normal; background-color: rgb(248, 249, 250); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;"><br>
      </span></p>
  </body>
</html>

--------------MFjc0u09lMsWVM8BM09BAvKi--

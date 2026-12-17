Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6D3606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 12:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=45wcWsDT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9CC3410EF8E;
	Thu, 17 Dec 2026 12:14:02 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011029.outbound.protection.outlook.com [52.101.52.29])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7EF2210EF8E;
 Thu, 17 Dec 2026 12:13:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tE83EmRcFXkLMSNkqy1NEU0ain8AvEI7a5Pl15xnl1PQZwqZ1DNnBY9ZbphaLZcbNdDiCSKuKVOZoiVxiMq8KUM7w46Cp/1DgdNucdz4p7NZy0Hp1IT8oqnqBi0BrMYihTk1hq9ugibYFQxivJQa1qegFlaTWXZuTQye9Q2aqm3XtwSJtPa5hwTU+/bDsGs2lqR1Id9I5kM/FGwKuYL26qZyvx0S/FogYnXNfk2O2p8oZbb9bV/LA1hdIF6JG1zJ1g7hCQxMR2R9MOUbawO0MMTLwNbh63HTxXHprpuUKP1NucwG9oEcEwAc8joE8euyU25/iXHTfpNJEC6ZhDGYGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5FBN96qwvvkfv7MoVm1cht2lgs1a9Yy2+aFYNKPwl6M=;
 b=UI7mDmnrG9WXQUfj0wXnkdyGZHv5MQ2V33bZfJTet/BL086Qwd4kPvClOqjAYEN/Bbl8e+cEGSl6DAs1wb/Hyaxqw1M5ze7tQ2B3rIW/3em41ZaFoijoDsuSc5bIxySM4wNF7zyJs2BOYXQHAsM6SZ1S8Jd1uTYsFAr/7uhYfhONm/9v7A3WjzNXHITfzQupM8osENYjSexCDvZtGAaY4zWyFljH/R5IsKGmA0tPX9yEdHz6tVf2Eqea2ZWRavYXknq8rJmryisaGx7oBNrjC/5TRlJlhkrdrkPI2jFQpzy6IKFRIsgUanLS4PoGjv9HJtg7R14X9B1CDBbJRXZrlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5FBN96qwvvkfv7MoVm1cht2lgs1a9Yy2+aFYNKPwl6M=;
 b=45wcWsDT9CWYplqdH1Hj4QcR/LKSXvnpAOAPQXb66q4xFvERqa5br6SV4eLjfHmYY53HVqSvGt1+T5U1jxpU0vTtvNQ0mW4hReXDo6arPXKqqk8vJ9w6eKi8vMgKil+425AUjXQa6gIufbd/LM/M1ieu8OLj/MtCgcswoV+W5dc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CH4PR12MB968995.namprd12.prod.outlook.com (2603:10b6:610:51e::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 12:13:54 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 12:13:52 +0000
Message-ID: <01cc0d49-767e-47f3-8378-9eeb327632a5@amd.com>
Date: Thu, 17 Dec 2026 13:13:48 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdgpu: fail the guilty context's queued jobs on
 soft recovery
To: Craig Andrews <candrews@integralblue.com>,
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 ZhenGuo Yin <zhenguo.yin@amd.com>
References: <957c31156290bd69c6ead089a8779192012a7a42.camel@gmail.com>
 <20261217061015.18591-1-candrews@integralblue.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261217061015.18591-1-candrews@integralblue.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0198.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e5::13) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CH4PR12MB968995:EE_
X-MS-Office365-Filtering-Correlation-Id: a973ed02-a7b2-470f-5a70-08df5c3736a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|5023799004|56012099006|11063799006|4143699003|6133799003|22082099003|18002099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: n3cJzfS689Q47t2QCczv998titnagkeo9mAF1xRIimOAYBD2LtxOHsXuePT2Sx7fHUJKswI4R64FViWXRukQdVKRLczpJTOxBzGwdRQDr1KROJn0GMueAcmaaKEKzvmWST1paFBQRRkG9eFulHk8e/0akNxpUYcjlLjArOzV6OnYvGjAB0xXZlJUBfIG+fypIKy5P0Sc3PMJNZU4+lJvVwBqs85jCGUhQxe5CeqC0LZTgW9XGyAWJ/kR8nV0SFcuYp9WbaEh2DEY8dmZniW9gbS2vAwOgooFQwqpqCYBvu7lymIDfgLqSCdv+gw9InpjqucNr7DsR87evceT3rWxTT3rsGHObtOyKjiUkDUCMKPotxWcpH2knxzkKT9FpPxm2RyzlstILiNAnsfYoL4WEpEMsQjlBwx/GyBBETd2hrpTYIDXfTroENDCm/HZMjPvl9Nf0NtiqlI7sLKtzukiexeH332FMAM9JqIs0GHo8jAlepvzB07pB3vkjQBnkPgHUSDfZz8TcypjzlolBWnuNr2rDTmtASDPNCoQyosLl7gMYV9Xqcdx6UBpqxefHk41/JF7VTMez/uYj9hI/qqp80x5bbynjVa6Y3lg7qIuHNMkFwDuKBz79V7lj6aiTyb5SC2Xf/J3rYDP2TReqhJVrtR45tO6JjITiUu6zZIs2oE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(5023799004)(56012099006)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bm55OWNCQTh2R2R1VFBDdVRsN1dBMnZHR1pKbEV1TnF4b0NqUVlXWFZTTFNl?=
 =?utf-8?B?bFF0VkdFamY2YzVSbG1USFZ5SVkxb2pCTTltSlhQZjRMN0xJeXQ2cjcxSmEw?=
 =?utf-8?B?QmorbTRUbWF2a3JYZ2R0ZjNwc1liVzZkejNSY0F5Z0I0N0c5cHFGMitaUWFY?=
 =?utf-8?B?NkVCL1VYdWJMbFlUeFI3RC9rMVFESko5cG9MeTFDMDV6K2RSYS9Ob3FSYThP?=
 =?utf-8?B?L0Z2V0wrZXNCTlpheWxxSURrWGNFRXFZM3EzZFhMRjYwN3dKbVAvb21wK2pF?=
 =?utf-8?B?RWRCNUZFMmhDbWJrTmlwMVprTEFXZGRrbHNHRUU4ejJJajdmSXI0cXFlOS9x?=
 =?utf-8?B?Q3ZvREJVKzl6OStpYWZGMjRHdkdZZDNMeFV2RkVHM09KNVpJVkNWblZQL1BI?=
 =?utf-8?B?dGtncHh6VXUycUVheWZTRlNJOWRCRnNFZWVVVEt2OWU3WXpCNnJWWVArMHAv?=
 =?utf-8?B?UElJZ1JxYzRhdnkzS1l0V2wvWTZNU1V4aGZMbi9OVEcvak1NWklWYnBidXFS?=
 =?utf-8?B?d1JQWEYyU1IrQkdGem5iRVM5UHJIY3JCQVlhNUp4aGZHVEM4Yks2aS9KRmNZ?=
 =?utf-8?B?NW9GZ1paS3ZaWnBRZHdBeUpTbFhrNGh0U0luc0dEZ2NZaGQxUWN5OFFDaWJv?=
 =?utf-8?B?SmJRYnZCQU5peHRhQ09KZkZUVWxlL1lCUDFLVThMVVF3NHVvc1E4K1MwRXN4?=
 =?utf-8?B?OFpTNlFETDNxci9ZcGIxam45TkFtNERHa2hONXcvWWJvK2hNVHBxR2liazVX?=
 =?utf-8?B?NzFtVXlITHIza2FlbUZxRWN0a3ZBTzgvVzZCNFdscDllNXRXbWlnVDJ6dHZh?=
 =?utf-8?B?cWtDV3JReUo4eGFzYlh3Nnp4Kyswdm1xZXcvSUlnSjVYMTdpZzJwMnNTd2hw?=
 =?utf-8?B?c0haS2NVdUxZOFo5clBLUGxpNWVLdGVYMlFHaHF4d3JDQ0dxMjk0S1MwcnFK?=
 =?utf-8?B?eFllbkRJUWMzcFFoNzlsV09WMFMvMisreE83MWVBUmZLRnpWM2JIaWQyam1i?=
 =?utf-8?B?NWZXT1RjK09tb0FzbnJkVjhoeklQYXFaTTRuS29JbGhkV28zMU9KcUZVV21h?=
 =?utf-8?B?TUJZMHE4ZjRQU0VqQmdWTmhYbGpkMlZPOG1YcEVPSnhvNG9sZlIvVERTakRP?=
 =?utf-8?B?eng2bVZwY25PVlNWUGNLZE9qWHhFV0hMWHExdUs1YWpxLzFiRXR4aTYwVFFJ?=
 =?utf-8?B?aFF6a0ZnZDllRlJlR2R0bVRBVjlKY0JTNDN1YVowTUpjbGk5YVRteFpGR2Nm?=
 =?utf-8?B?YWdXbktwc3hzcm9kb1lGaGZRQXIxL3dOZmxnVG1aRmljdU5VU3FNRkIxbkhs?=
 =?utf-8?B?U2ljZmlTZVdkMkRRbEdKS3hhWHZnOVhmVy85aEwyUmRjWk9pVG5kYUJJUnUv?=
 =?utf-8?B?ckRremQ2M0VvWkkxQmZTd3lYakp1eFBIdzZTWHE5cUNVS0h6TmhZeVdSN0Rw?=
 =?utf-8?B?aWFDTjBpSENudGdzbGhIaGd4bU5ZSUNqMTBBRlBoTHFkQUpZcGlIekNvQ3ls?=
 =?utf-8?B?QXlkU0RiTkt5VjFMV0JNMHlVSW5vQXdoUzdqUElPNTVuRDRkZzFyWUFONnFG?=
 =?utf-8?B?TkhBSnNIZTE3YUpyVTZwVDVQV0lkL0U5ODF0dHBTbEIyd0t1NFkySFQ0S3hl?=
 =?utf-8?B?NmlkWlRCQ1hLcFk5VFZYcEtCQ1JwU1puRys1cGFHc3VlblZKWnFhRGNhWWEy?=
 =?utf-8?B?KytEWmo0RmtXWmp1TXg3UUdDTytGb2RvM2lMbmRDVm0ydWYvUjVVaEM4QXQ1?=
 =?utf-8?B?bHJ2NkNFL01JUThhR1Q3dit4d3dTYnZlcExQbkpCam9ZTHhUdjJDN3ZVbG8w?=
 =?utf-8?B?TzNzSW1BYW9DTnd0dHV0NmtkY2FmbmVsR2VlTXJ6NHpuR25oY2R6VENrOWJQ?=
 =?utf-8?B?SE1qbEY4VzFlVUNVTXVCN0o0TklHUmV1S1FlL0U2QXE1QXJCc3FWeGVPcVY1?=
 =?utf-8?B?YWZEWmtKdVRyVFBDc3V0RDFOV0p3dTVPMGtmS04xbTA3UW9rWmtnRFJnSG0r?=
 =?utf-8?B?U1dmbEVNMXhlUmpFeXVGc0FZOHdRYUJTSzBoenJmbnJLdWJ3TnRQRS9pOG5B?=
 =?utf-8?B?bytLaUp6RWFkczRrT3lEYk1QTVRQNVdVZ0tIY1NDKzZtT2VUNmlQQS8xQUdw?=
 =?utf-8?B?VHJXQ3c1RWxtZ1p0QzR2YkFPMnc0TjRTUzBBK25NTEsrUjRIQzV0WVlDN1h4?=
 =?utf-8?B?SlBjUHBKVEo3dGtYclYxSTVXaExyTTZxK294c2ZNRTNhempRQTFuTGQ0Nmdy?=
 =?utf-8?B?NGlPR29OKzBLTVNERDBxYlBsVkV0RTNkWUh5OXhiQzNIZXYzMVdYdExRbHJk?=
 =?utf-8?Q?Viw23tnO5Rm/YwZqI0?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a973ed02-a7b2-470f-5a70-08df5c3736a0
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:13:52.4658 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jfp2OudJFj76NXFLvX+35Qzn23IXPcRkKyQqLR5npbsfh6Nl50Bp8hGwHCgl+p9o
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB968995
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 07:10, Craig Andrews wrote:
> On Wed, 2026-12-16 at 16:10 +0100, Timur Kristóf wrote:
>> If we both agree, I can send a series to delete soft recovery for good.
>> What do you guys think about that?
> 
> That would fix my problem, so I'm in favor. Thanks to both of you for
> explaining.

Works for me as well.

> 
> To check what that would look like on Polaris, I booted 7.3.8 with
> amdgpu.debug_mask=0x4 (soft recovery disabled) and ran the reproducer
> from the issue again. Every timeout went to the gfx_v8_0 IP block soft
> reset, and every reset worked:
> 
>   amdgpu 0000:08:00.0: ring comp_1.1.0 timeout, signaled seq=42, emitted seq=44
>   amdgpu 0000:08:00.0: Starting gfx_v8_0 IP block soft reset
>   amdgpu 0000:08:00.0: GRBM_SOFT_RESET=0x000F0005
>   amdgpu 0000:08:00.0: SRBM_SOFT_RESET=0x00008100
>   amdgpu 0000:08:00.0: Successful gfx_v8_0 IP block soft reset
>   amdgpu 0000:08:00.0: [drm] device wedged, but no recovery needed
> 
> That was 4 resets in a row (with 0, 1 and 4 jobs queued behind the
> timed out one, and once with no later submit). The desktop on the same
> GPU kept running. In each case where the application submitted again,
> vkQueueSubmit() returned VK_ERROR_DEVICE_LOST, also with jobs queued,
> so the result no longer depends on queue depth.
> 
> Two things I noticed, in case they matter:
> 
> - vkWaitForFences() on the killed submission still returns VK_SUCCESS;
>   the application only sees the error at its next submit. That matches
>   what Christian said about syncobjs.

It would definitely be a good idea if we can improve that. As I said the kernel side for that is already on the mailing list.

Regards,
Christian.

> - RADV printed "This context is guilty of a hard recovery" when nothing
>   was queued behind the killed job, but "This context is innocent" when
>   jobs were queued, although the same context timed out in both cases.
> 
> I can test the series on Polaris10 when you send it.
> 
> Thanks,
> Craig


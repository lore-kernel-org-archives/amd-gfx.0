Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B8D606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 18:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=etfbPNOW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DA3B10FBE6;
	Tue,  1 Dec 2026 18:56:43 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013034.outbound.protection.outlook.com
 [40.93.201.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDA5A10EA3C
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 18:56:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vLY9qqbdsx/R/OtfaeYxPSTyfCOqZ/ZA8kMXZC0vCN1sr/KAASVUXTI/tOQTy8BuoU8q6C1HVi7LFQdkXfJuTTHz8/qJfwcbkAEAwUbu5//mOfx/MTR7LoScT2kgJmx/g2y66pFtSuTcIerJkv/DJlRmyH/NoKCJwj9BROzDXpM/7AqirWc0uMA82X89MGN2fSG4Xp1+DZ8JulbdZ/oqTM6Tor1WcytqhCw05V2Oas5SGlvh+8hzB6KR3U2iJRvfg7KqeRtkpup0lpc1nk5Lo8CtxTeMAa5JIJ0f3+AItzsHIVgnrd0R1PfwntiP2pZ6WPDYQLPuuGNPgbcOR7Y1pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AIoiCdcQBQhlD1GZ2nu5rLrs1cbr6fywhmRFuaQrHTM=;
 b=nUP46JU/TnvWK6TsvkWCiZ2hILnukMSlOTJaKHYIz2Bs1GjSvXEs8QPmHeUu3tmTM+dbERtdOp5X95eVLQT677PS8yC7yM5KsfGrIUQa70OwPzWUa3eerhqbVcP51zknxfZBOiVFfZEtpuu0AqMm8EYd52lctI0z0rL1Sou65ZbAYpHT1mzI9poA0lm3SwCYW3VP0pRX+r7z1ydt8vtIQsSkK/k8QaX1bnDLbWD4OMeeislsNTImdQ7iYLfh6nwT7Nkxfg3coW3IvcdKKhOcILqBJnpdl2SVmYJnOwF5j3ldzeCcHx87rT3JhC7g1W5fKI/SmxCL/qYp6+JdueL/5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AIoiCdcQBQhlD1GZ2nu5rLrs1cbr6fywhmRFuaQrHTM=;
 b=etfbPNOWResFftgXdv3JyuxY8jxkS/wj3qgHIUoysvkjZcLS6U08cba1cq1SLphqbj2Z3l43W2n4H1umwCqqTFPgk+5OIp7vm7+Qnq+wvn/mbx9weyBI9P3iRZiiysoCyZG4Xur6Bn96FHLDaR4LWZrJz4/kqh2VDkc+PaEJaK0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by BN7PPF48E601ED5.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6ce) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 18:56:31 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 18:56:30 +0000
Message-ID: <48659c74-c562-4249-abc6-870abc0327b7@amd.com>
Date: Tue, 1 Dec 2026 13:56:28 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdkfd: rebuild CWSR trap buffers after hibernation
To: Heng Zhou <Heng.Zhou@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Lijo.Lazar@amd.com, Christian.Koenig@amd.com, Emily.Deng@amd.com,
 Victor.Zhao@amd.com, phasta@kernel.org, HaiJun.Chang@amd.com,
 James.Zhu@amd.com, Tiantian.Zhang@amd.com
References: <20261123095605.162656-1-Heng.Zhou@amd.com>
 <20261201074450.324480-1-Heng.Zhou@amd.com>
Content-Language: en-US
From: Felix Kuehling <felix.kuehling@amd.com>
Organization: AMD Inc.
In-Reply-To: <20261201074450.324480-1-Heng.Zhou@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT3PR01CA0145.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:83::14) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|BN7PPF48E601ED5:EE_
X-MS-Office365-Filtering-Correlation-Id: 177132b6-ca7c-4d57-d8ca-08df4fdccf95
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|4143699003|22082099003|18002099003|56012099006|10067099003|11063799006|261026140227099003|261028144727099003|261022105027099003|261026121527099003|261102130727099003;
X-Microsoft-Antispam-Message-Info: YjJhUjURez/t6ulQu7P5p9zZFICTnfxD50A+SJvBwcroSh+jR0zjfLZKimnNsSxQ4diZd78xYS0tKHhz5q0+sElQDITmvGCsN0dNfZfSZYnOT//h5WMOF/gUHlVpGTnFjSfnVt+QtAcGtS/GY10GD1470t2xBQMabuol9bSfGWXsmTMgJcj4oi7QuvGfp7ySiIFQsDnmNtenrCw25Ti3V7e2ZU2i2U+sfu9jDAVa52+sCJqPo69WsVVD0X+7iT7IKwXaFaukrNVG6yyF7iHttJGVpgB734l4l8ql5RR+v14J9mAl+LnYFKKavRitQn2423Ft5aO0PdXep79onrMDu8DjZavT2cywYQD2bujCsm1AgNQw+9pkm/Ey9JoJ5gG6z0XIpuCMxcyLahVKqGxFqDSKsQqHTvFkwAi8I2/VYQ+S8PEi67UK3foieixAZJ4WlV9gXMS5vCkID/T2jNDziM7RD5jw9lC8S4VzwFFdqzSiLfj8vGX5XsbFTUjqoDf0LqxPDxJBIrkmWebspjUkxU6e3S85nHjEl1E+42UPTVXH5LU5dwA/ZBGbQIPUv08CIrU5U4zG+N0dakv+IoSPjTLiBQcA6eNxo9OutzE9SisT6eBGR4nv1X5WApEvnRQPTDP6VSDp/p1W9pDyyYyATwnnc3xXuqqOx7ouqU2Noq0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(4143699003)(22082099003)(18002099003)(56012099006)(10067099003)(11063799006)(261026140227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261102130727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dVU1Vi9UQk13YlpOQThEY0pROUo3Snk5VjhJZ0R4Y3FHZ3MzQ0pxZWphR0Y5?=
 =?utf-8?B?U2tXM2ttWmJPTXJ4RHo0eTkyd2txVUZQOWhhNTdUWXIvY0lVa0x2cDgyaHZW?=
 =?utf-8?B?Y3pOa2w1NVJFcnV3K3hlV2oxSUNmdTRsbkx5V3F1elQxYnpkb01nM0ZBRllR?=
 =?utf-8?B?ZHo5Y0hHMU1kK3FiVCttWE5rMmRsSHZBT3psOEsxdzlSMU1ROUJNOExtWXJB?=
 =?utf-8?B?S0xnOHo1dEcyekZrVm94VVNjTEJNZE1lem53NGFHVWlUWUN0dzRGUTRBVjgr?=
 =?utf-8?B?WjF4bi9FNDBnL0VGQkJWdjN6cUV3YStuZGJZenRZN0w0MWR4K2EzOUdFc05Z?=
 =?utf-8?B?Y3pmRTZCNW9KK1doMldPUTRzanhqcnRNNjZPWnJWRXFDVkxlaVVXOG1MUHRK?=
 =?utf-8?B?OGwvSDRieDlYeXpobVJSMWUvWXZRN0o5bmRnQXFYQ24vR3htNCsrMURKa2RD?=
 =?utf-8?B?VzhyYWh3b1o1dEU2c0dJbERPS3RlSFR0VFdlclBZeVVuc2lBcTk2ejhSbkcx?=
 =?utf-8?B?SGJFT2kzbVF6aGZlMlVPU3hMN3l1dU53VGRIbEVvR3VWN2hRUVV3eFB6S05v?=
 =?utf-8?B?UWwzY1c0cEdmbmNud0pQbVFDMjQ1dUZpTHpvQXF0VURDTkN2cDFNQkNuQ1Rz?=
 =?utf-8?B?aHJoWjl2M1JtN2U2YkNVNkR4L1VMYitrMUhONWVob3dvWGEyWnp5bXhPK2RE?=
 =?utf-8?B?bXNPZTB3Qk9XMFJOOElLTVkxY1hMY3BDZkVFa0FUbHRlWEt0Q3kwOUh3VVpp?=
 =?utf-8?B?TisxOS9jbFNycUF2amhBME1sSFYyVnQ3b0FTaHhOWmlDaEM2VTF3QVptS3Vr?=
 =?utf-8?B?RVVhbGpzNm5MakJTNTJBR1ZyV0FlV2gzcjhOWDV0OXBBeWE2WGFER21NR2Zy?=
 =?utf-8?B?cGZsbWYxQkJ2N2loQ0dtQTVHdGpSVEtSOHMxa05YTTNRVTM5NEprR1RGdzM2?=
 =?utf-8?B?NEVRd2VJblFTdUdOdjFBYmhGYXZjWlltMFdFU2dRY0FMNk1DZFEwN1U3V09p?=
 =?utf-8?B?c0lCQXZjMGtYYUc1bnVoSkVYVEEzNk16WW43ZXJZMmwzMkFDNk44aTZQbmhz?=
 =?utf-8?B?NUZpTzV2VEg0bHdjQlNwbENhVVNwMXp0Y0h3dDRTOEFDSDVFb25JTC85aWdl?=
 =?utf-8?B?OWtSZG1HY1B4YlhaY2ZidXBUQjFVYVlIVkNCNnlPTUNVc3ZsYjZTRW1BMERa?=
 =?utf-8?B?S0Nlc3dITW9ZR0VHWFJYU2g4VG5FUmI2SUx1eE01OXB5blhid2RZY2Z0SmNr?=
 =?utf-8?B?bzJRVHVBYlRYVTRFTXF3M2dDYmd2Mmh3dG9oZE5maWs2NWovWW0vSER5THFs?=
 =?utf-8?B?Nng4dVFxZlRGKytuOWdnOXZ5NjIwZlVXaVc5dEhDVUJyaDczMmI3aHE1VDBG?=
 =?utf-8?B?cVZiSXZ2SittV2FtYlBQZGtYN3VBeER4VkZaVEJ3S25IUmp0YnhZOWtaZDJF?=
 =?utf-8?B?a01YYitZbW5LbE1CTzNmZG1PNEtVcm15TDI2M3dPcEFVYzc4TG42dzNORVhR?=
 =?utf-8?B?bGxqdGFhUXUzUS9jTzlieEJOZ1JiOEoyRWFFeXVXMWhhbUFKdjQ2V1pBUDcw?=
 =?utf-8?B?bk5Cb294SUxYNHFOOWsyUU5uTmwvMzVJWS9USk0vd01JK3V0ZVFKMjlTQUFx?=
 =?utf-8?B?VG4wZFR3TEpzeUxKUjRKU1lSVDM0b3VNMGpsVk5xbG9URE9haUFWRm5lZnRG?=
 =?utf-8?B?eVNZaXNBUFpZdkh0YmNiY2lYL0RTRGdITTNlNnBZSzk5bjZKcVRQUTA2a2RY?=
 =?utf-8?B?Q09JVDZGQTBtbHNwaStTSDF4Uys3TXhvQzhtNW1icW54V1MxUnhPZnBJY0Qz?=
 =?utf-8?B?cDRHaCtpb2Y0bUw1S1NJQVNZeE85SjNweDVBYzd2STQwaGhqSW9ZRXlWOXpV?=
 =?utf-8?B?TVVEMmZPQU5Ja1hTWUU0Z3A2NFc1ZU1QQUMweTlaRG53UjBwclQ0QzNNZHRY?=
 =?utf-8?B?a3NKSmdMd2RDUkVzZlZsVjM3S0xQdDRwYTQ3aDFnSVlpTU9kY2ZtaDBzS0Ry?=
 =?utf-8?B?TUxUNWo0b2h1RGc5TzYxSDhjaEMwY0ZhZkJZdnNldUFnZG1XTTk0MlIwWk5M?=
 =?utf-8?B?aW16VHFOOHhsakN5UTNRMnE5TGRzaVQxY3I3YW9wditBQmQyUlNxWmQyeWJn?=
 =?utf-8?B?TUNXakx5UFRLTGwzT3FnQ1ErVTc2R0J2NW9mMkNhNVZIYmVlZWZDNncyRDg5?=
 =?utf-8?B?YzhYZ0ZNY1FBb1krZmhkZ2R2eHZHV2RNcGNIQU05NUhQVktOb2owZlNKWVN6?=
 =?utf-8?B?YXErUVRxc3hBTTFWbEJVNW9vR0dyaStsTEh1OUw3U3NlL0ZNYlg5eFBKTWZn?=
 =?utf-8?B?cTg3b08ydDJidW40MFpCVGhhcW1NOXAwbVhPOHNhQlNaUHdTWEw4Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 177132b6-ca7c-4d57-d8ca-08df4fdccf95
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:56:30.6837 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iL29/iI9mU/pboDnOUHSJlMiYSpuft9NeszsmJA6UovkX2viAMmrPwsUQuPfimk0WI36y1n6im/5Xa+04tG+Sw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPF48E601ED5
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-01 02:44, Heng Zhou wrote:
> Hi Felix and all,
>
> A quick follow-up on this patch. Could you take a look when you have a
> chance? I'd especially appreciate feedback on whether rebuilding the
> CWSR trap buffer before restoring the KFD process queues is the right
> point in the S4 resume path.

Before resuming the queues is definitely correct.

The patch looks fine to me. I'm not sure if there are other pinned 
buffers that may need similar fixes. We just moved MQDs to VRAM on some 
MI GPUs. But probably S4 doesn't matter on those GPUs. Also, some DMABuf 
exports get pinned when they are imported by a peer device that doesn't 
support DMABuf move notifiers. If we want that to work with S4 we 
probably need a more general solution for saving and restoring pinned 
VRAM BOs.

Regards,
   Felix


>
> In the S4 test with the patch, all 32 trap buffers matched their
> pre-hibernation CRCs and TMA values after the rebuild. The HIP workload
> continued without the SQ errors or queue preemption failures seen in
> the baseline run.
>
> Thanks,
> Heng

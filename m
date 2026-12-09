Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64963606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 21:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zbvQZJi5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01A8B10E87A;
	Wed,  9 Dec 2026 21:45:14 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010046.outbound.protection.outlook.com [52.101.85.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C5AE1126F6;
 Wed,  9 Dec 2026 21:45:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AOQfv7HNDWSpngd/sRPnUz+MjkYHQXWZ08I34Htqt2WJz1UcTaUmZag7sEUbjQXwr2dtJq5h0FJxPPkZWaKpEGwRr+L6XnZA8KZ9bE/BqC4FPItEfZ+TH887N+d1njcqbcKoai01+V8nCiyStmpotJ3N9a6tC0KwLGQwO7SuYjA1K9vw8MWo68MOtQVdIB7lmcUBzCLUMv8s18qN+L/pD13Q+39b7dCUpc80VPavyq9iA1v2vGhCWTzcIKHLLzWLrgd8KKjZ01Kuw7OaMyCN/VNDNRLYIm2UrYOVTgSx038rk/VsflESFiu1Ry1Shj3ZcBGwt6TJ3euEbm1QUTstfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jmjEGUQFcBh/6IUosKrM/MVBTr565WZG+1Dlrpas6uw=;
 b=nq2eHCo2QhubwVmviFJQp/e9np9Ms8qbujnoNx+ZOx3JN/VZghlRalflCuNtlWKIoYzqUo8wpmGQSZP+0cQixY3e65NqJJi/+0/M9nQGHaUNjLNIPs6tpQQ38/yA6CEMOpsnb+/ByLWJl8PERVXhgA4+5WJ9ifbi5nw6Us7cXUgD2lh8OuN2mYWfuxF5FSY0E/QexB5rMWNQsBKEr3xQDCRyZWTBGKS1yPEzZtLRnPFxrE6humrObnFioR+dYEvjNRZ1YCSMTjblf+NWBmq1NABZ6m3iByxqN3rHzD50UWQEJeuO7XiDMxieJFa4TmpeqvPJ2cAO4z+klOgiZ0OUrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jmjEGUQFcBh/6IUosKrM/MVBTr565WZG+1Dlrpas6uw=;
 b=zbvQZJi54KsvTdRLPm4oIXTrtmc8TJJ1LMwWN0sV+V+olUoui7t95sJB2AKoq92Q7Xo2auVn/pIOdbQroFsR7jxvIu+cQzTnBDrxY1sdTZKXXCv18ijXexDs89MZpxaHTR4C/3J24i9z0QyNAYhkYEn/lcJU8vWqTqIL/3vBjFw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 LV0PR12MB850562.namprd12.prod.outlook.com (2603:10b6:408:608::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 21:45:03 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 21:45:03 +0000
Message-ID: <cc78b1a5-e894-4e5a-adfa-c860f969401c@amd.com>
Date: Wed, 9 Dec 2026 15:45:01 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] drm/amdgpu: fix the S3 suspend abort reset on soc15
 dGPUs
Content-Language: en-US
To: Rosen Penev <rosenp@gmail.com>, Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jiang Liu <gerry@linux.alibaba.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org
References: <20261209040158.12894-1-rosenp@gmail.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261209040158.12894-1-rosenp@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH8P220CA0005.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:610:25d::35) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|LV0PR12MB850562:EE_
X-MS-Office365-Filtering-Correlation-Id: 15de8931-1dea-4d54-529a-08df563daeb1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: gFFnwcudAr1MWCvTHjqWkm73L1F847Dj2MZjG/hlcvoGDugO8JW4xYNfstU/ega7CKQlBfn2ekSKLKgolweN9S43tP3EHddPv8o/FM6xIVSN4fe2fM7+dRK8xzkHQ20wWFe5AOx9uOJMrNOpHWR1HzG1ALRjsXWkgfXPnMkJ70MXxH0XjaBNWEZOCtM3bPPtEyd9Ab4QNsGASm2mDxZPPI4f5nCq3anc4ZDwamlMa/OAWN6tuSHfSl5tAFKG0sHNan3NFEYAYGhaOG0Xco/QOj3NTncxXMNU1GgfhDpAHr32Z4pi+wl4krRNRDpPfdNIJgUAzGNBWDsInuWUK7uYAkjPrxKL1M8CbONKFDJuYAmBk22vkQuEQYJkg9pKPW/xXIUWzujaIGbQZgRDE+huooGRhytFSUy9DUZ4TUpvRJupEQb4rqj7SOLXnCoO/Ky0YZX73sSmESj5ZONa08fsgRevrza9YhhoBWLr/DqVrzc64gCLDpuI6qCF/aZcFbJXSSgjYNIvMszESNE/7FKqU4gnTlts4NLkJte2c4TiiQ9a624rl3zb8GO68/ND9DuoB3NpY6Z1Du0DH8Kp9moDuketisBak0pasfPFOvYElCk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5867.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(5023799004)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YlZHZ2RiZ3Q3ak1WV29Lc0hqc3NIaTNERVJQckREczJNMVRaN2pITXFoVFFh?=
 =?utf-8?B?VzY0RnZZRlZ0VnBWYUpyUGt1QVhNa0Q4UEhJbk5EZU5tOVFseEp3c1Q0SWJp?=
 =?utf-8?B?SEdCZU9hbUpnN0FGK1JqbEtxajBJdlBiQ2RXT0lnOEtuSlQ3VjFaSXpidGdw?=
 =?utf-8?B?NWU3ZXFOeGRyeFp0ZklENWI0WWhQZFNRMVB1T1AxZHFKc2VOWTFjNFhnNm4w?=
 =?utf-8?B?V3pWZmFPTmhnT0dVdmNtQXFOQ3NhWWlid1FDRUFQdWlDYVBnY0lUMzNYZzEy?=
 =?utf-8?B?USs3VjltelltL1FXYmJxai95QWNJckFuakhVcGUvdCt5a05wMVUvYUpuekJi?=
 =?utf-8?B?UWxic01ZNmYwRmxmUGM2S3FxSll4REIvOGkwS3k5Tkl6akJrZjNQUUZZV1NE?=
 =?utf-8?B?RjhMR1lxQWsvYlJVQ1l5SHRvbWxiYXltQmY3NW1tUklFVkpjbDdRaS9SSTcw?=
 =?utf-8?B?Qi81RzR0RGZKZmR1cjZnLytsbkd1Q1hnVnpWelUwMUZQSjk1OUZCcnlPSXk2?=
 =?utf-8?B?MVF0ZC9MNmFFUkt1TGdtZE5EYnVmaFJ6RHUzNGovMmtaZ1Q4aTNpREQ2Z0V0?=
 =?utf-8?B?Qit4dWRVMDViN3JIZUpVelg5UUI0YU82cFBUSUUrMWkxbGhUazVQWklScmw1?=
 =?utf-8?B?K29nSElzMEkxYktZOWk2WHQ3QnAvY3FTK3NTUUQyaXVLeHBJUjd1NFZZaDB5?=
 =?utf-8?B?ZnZUMkRJSHBFd0VEV3lpWWlsdlBqZlV1amJXUGEzWGVDMWZoVU5aRmMyYXNR?=
 =?utf-8?B?MXlOaGxZWE93SjRpaGJyNjZsNlUrYitJTVNEVEJ2YnNPc28weVpDaDk3a2RH?=
 =?utf-8?B?K2hNSVh0MmRlc2l5bVZVVmtJSDgxbHFaT0NYd2xwcytaK2hEM3o0dDBLOFF2?=
 =?utf-8?B?ZFhhZWZXcjJFRjNac05ldE9BUWhOa1kvU01JYnlxQStwWjBVMExnNzk4TUNv?=
 =?utf-8?B?OWFMRUhLRGVsOWdyUTBWSzhncGs1YWQxNldLLzVHSU9aTW9uVzRkMEk2Rldp?=
 =?utf-8?B?V2xwTW02dGxNczY1NUs1SnB0MXZDL1JZV3FocXpKNC9PekZJK2JGKzlDWVZ4?=
 =?utf-8?B?dzB3RlVZajRXYTZGZ0FHNG8vRnR6TjQ3RmFqLzdBbUdFT3J2di94K0xpcEFI?=
 =?utf-8?B?eUxrd25FU1BycTllVFQ1Z2tLNlNpRzZ1VHhET0s4TTN0N040TDV6R29td1pU?=
 =?utf-8?B?L2k5VER5VHZwYUFlYzgrMllIQTJXdGdKSHcwdmpzL3pxeWlvM09VbEkyZ3M2?=
 =?utf-8?B?Wk8xeVJZUkl4T09nWVpRcktNbFVxMU9UOXZob3ZHVTVGdldqLzNuRGQwdlRh?=
 =?utf-8?B?ejVNZWVzbUNTelBheTNVK1puY1NCVjZ4UkVtcFp2cFBwdjB6YzlxTHJsQU1F?=
 =?utf-8?B?M2dXOGpoQWJzMjNoVDhsbzk0U25kRTNIUFJiblIrVnNKd3JtWFA4dDRIb2JJ?=
 =?utf-8?B?aS92Y2ZSNWg0ZGdzSHJlUFlVa0R6TDVuRFUxOTB0NHZtMkJUTVEzQUpTK2lT?=
 =?utf-8?B?V2ZhMlFWQTZieE5uajRrZVNDUjVYVjZ0L0RKOGRyakpWZUdPMHdLelpTM1VR?=
 =?utf-8?B?YXd6MldGZFM4K0ZCNEEzUndoeXZoR3VvOW5MbHhTYk94cyt2SHZ4dHJPdDJW?=
 =?utf-8?B?ai9CamljSWRKOTdqbHpuOGt6S0Z4QVVuQXVuUTFnNkdBdXhPWEtzRGtUL05T?=
 =?utf-8?B?d2lFYnhCTUc5NjdaZUd2LzlVbk9ybTVMTnpvSzNaWFgwK2NQTkpjbmw1V0FJ?=
 =?utf-8?B?SkNhTEkrNDZaYUJNZ3AwdEk4dWtzSXdGYUpVcmJFN0pJenExcStsR0FYKzNk?=
 =?utf-8?B?MVFpeEJhWDQ0MUhrTG5Lb1pzeDRpVG9ySGFTSTFTQ3ZxMDUxZHJYUUxPeW52?=
 =?utf-8?B?ekZHTDFpeTI1Q1F2RXg5MlZlWWpNTSt2UDhDNTFxRDY4ODlpWkZJUGpvQ1dr?=
 =?utf-8?B?ck9WelJhOUFtZGc1QXpha0ZDWDlYMEFFbXhjZnZ0ZlduV0xVNUxKUjRNSkR4?=
 =?utf-8?B?WkkxWlFwVFFBb01hYTg2dVlqTklNZXNJcXZCSmdWOXE4WUFYL21icnRHMjJQ?=
 =?utf-8?B?YXZFbWZ4ODRVeFFielIyK21LeTJyY1pFU2ZTMDk4MUlwTFpsMEV5d3ZaV0xr?=
 =?utf-8?B?cUhiKzI2b3h5d0hRZHNmWW1ydG1NbmFCejJGdjBJUzVqWGUvZXFWUTlXT2dC?=
 =?utf-8?B?ckswc2I5V0FDbEJDTGNqS0RQNURNUkQvSUh2dklxSEhEVDFBV1pZMU43aDNs?=
 =?utf-8?B?dndlUE4zMlRYaGRvN2x6SENaMFJack1uYTNiYUh5RE5zdG1uQklhV1lkeThJ?=
 =?utf-8?Q?D1ojUsCrmiOHseg66d?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15de8931-1dea-4d54-529a-08df563daeb1
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:45:03.6237 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vciYOI3cl/uZH27YCK/4Eo+pwieBz4U2JsrSgvX1h4K7/K/JZoY5xCeDciQUJ+VoBpJ0apSFIIEUfG/Nyb0UKg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB850562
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 22:01, Rosen Penev wrote:
> Since the S3 suspend abort reset was enabled for dGPUs, an aborted
> suspend or a pm_test suspend leaves a Radeon VII (Vega 20) with a white
> screen on every output and dead HDMI/DP audio. The reset undoes the
> vbios init, which nothing redoes, and it clears the config space of the
> HD audio function after the PCI core restored it.
> 
> Tested on a Radeon VII with 7.3.8 and
> 
>    echo devices > /sys/power/pm_test; echo mem > /sys/power/state
> 
> Without the series the display is garbage and the audio controller
> reads all ones; with it both work and the compositor keeps running.
> On next-20261208 the series is build-tested only.
> 
> Two problems on this path remain open; I could not find their cause:
> 
> - After an abort before the noirq phase (pm_test=devices), UVD
>    interrupts no longer reach the IH. Every UVD fence completes only
>    through the fallback timer: the resume takes 4 s longer and VA-API
>    H.264 decode of 30 frames takes 9.8 s instead of 0.13 s, until a
>    reboot. UVD0 shows INT_OVERRUN in UVD_MASTINT_EN, and an amdgpu_iv
>    trace has no entries from client 16. An abort after the noirq
>    phase (pm_test=platform), whose noirq ASIC reset comes first,
>    leaves UVD working. This happens with or without this series.
> 
> - After a pm_test=platform cycle, whose resume-time reset fails with
>    "psp is not working correctly before mode1 reset!", the next
>    pm_test=devices abort fails its MODE1 reset with -ETIME and the GPU
>    does not resume.
> 
> soc21_common_resume() and soc24_common_resume() also reset the ASIC on
> an aborted suspend without posting the card again, so they may have the
> same problem. I have no hardware to check them.
> 
> The analysis, patches and messages were written with Claude Code
> (Claude Opus 5.5); I reproduced and tested the fixes on hardware.
> 
> Rosen Penev (2):
>    drm/amdgpu: post the card after the S3 suspend abort reset on soc15
>    drm/amdgpu: restore the HD audio function after the S3 suspend abort
>      reset
> 
>   drivers/gpu/drm/amd/amdgpu/amdgpu.h        |  1 +
>   drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |  2 +-
>   drivers/gpu/drm/amd/amdgpu/soc15.c         | 36 +++++++++++++++++++++-
>   3 files changed, 37 insertions(+), 2 deletions(-)
> 

Which reset method does your device use?  I wonder if you force pci 
reset does it behave better?

FWIW there are some gotchas that Sashiko raises adding this flow you 
propose, you should look them over.

https://sashiko.dev/#/patchset/20261209040158.12894-1-rosenp%40gmail.com

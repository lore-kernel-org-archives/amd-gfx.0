Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489B6606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 10:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gEDK9/XR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D944110E149;
	Tue, 15 Dec 2026 10:25:59 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010008.outbound.protection.outlook.com [52.101.46.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C00E10FD40
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 10:25:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FA2K5SFqn6/uy1aOCssocA9XvjDn1ruvhCb0nUukBOWMqTYWhzMyTuofIwDl1oWyzI7O7dp7/M/kwRpNzsDvPhlJ+XQgnDWEVhm7RCJg5BBKQVEtlqVIU9bGngc871YZDedgOgUHuQNVBMID4uY6ISlPlpw+vfZsP23egN1DQCmoSz0n+mMc7/ETFVVUquhuApeSCS1JrhJylJjfBAwuB7m0uGDoxIkQpbgp7jFafx55A35qhyK/5pFv+6dgEkJkD8Sb4eKAxkkL/VIX28PPX77r1LC/a7Tfjpg+APYN0ZLJSswfJTEN97gFXrsRr5slm5eHjKNXZQaQIMWm5zgsBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ge7VsplZ6Ep3F4Hj0BWPv3aDzMBFi1kHROG58b9SfxE=;
 b=W3+ZwvM0RR9h89iJm87VS1q8QXsl1cwiMoJP6fMA3h0NvCHgQrJw42t6BtVuTLJAorxMWZ0/rCpOtOdxJ9dlyrJFZq7nznsqyzuxvhW+aRbCj0J7/JWFMASP1jFGHEP5GHzzV+BB0UBzp7cfu7GnVNQlNihrYe+hFUhenfQXG7wHSBT1saYZqDo98Ip+0kV7QIT1YeJRm/tmvnb5kDrZJEpQ3aftIejWVIL387BwyseXyAI22GbSdK3DvhAo1YdzuE29FUDxmocEA5ju5AmB0iMsczLXKv7PsFZij7z5gorr8yvrWZxUo5rwUkFZH8w2cQ1K+ixyogXlXksCFikZjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ge7VsplZ6Ep3F4Hj0BWPv3aDzMBFi1kHROG58b9SfxE=;
 b=gEDK9/XRHp7uxY1RxC4JAa74Kx7HiyqQriknCPgJnn/Y8ZOdqRgfSIb3F4B44OtZPEjP666J6R62nZl6YrrQU0/ZkL+u/+sUjUXg6Iz3L/Pv2g2XlnkiFaULIFKB/uZOwZeZmas0oxKfBBBVz+xf+YuFDyrGGzq/q++iKHVPcm0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DSVPR12MB827618.namprd12.prod.outlook.com (2603:10b6:8:3e5::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 10:25:52 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Tue, 15 Dec 2026
 10:25:52 +0000
Message-ID: <fb2f172b-87f5-4953-a086-8a3092665058@amd.com>
Date: Tue, 15 Dec 2026 11:25:48 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: drm/amdgpu: userptr BOs can be mmapped after their creator has
 exited
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Zakaria <zakaria.belkadi@inria.fr>
Cc: Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
References: <20261214163231.55223-1-zakaria.belkadi@inria.fr>
 <07c3d6e7-cd97-43ba-b0ff-3f66354159ab@igalia.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <07c3d6e7-cd97-43ba-b0ff-3f66354159ab@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BL1PR13CA0433.namprd13.prod.outlook.com
 (2603:10b6:208:2c3::18) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DSVPR12MB827618:EE_
X-MS-Office365-Filtering-Correlation-Id: b0d1b689-b74a-4347-6690-08df5a95cb6c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261102130727099003|10067099003|56012099006|261102123227099003|261028144727099003|261009223027099003|261022075727099003|261026140227099003|261026121527099003|6133799003|261022105027099003|4143699003|11063799006|261021121427099003;
X-Microsoft-Antispam-Message-Info: hC8jXOfIJgC0mStQfkctGelQ0wlUSX1T7yQGYvbAeUsEQ1zK7Rj/1f79tJU5cNN/delfsMOAXizNPWBGu52o28Zo3mESr4KJ5ZIR8uYu2/qLxTruiSCPnE+N2JiRNaQxXGwipex19QfFDc2XMv8Hgkz3cG5GjWhTDVXMs8B3SJEGaEU9zddUYRicXgsRq978Wlkl3s5In8NI+i6+ezW4m7hcrjFtKZ2R71rg4hG1RNLK6Mo+BM9GLmMFxup9ylcKRFoGBQ23suR/A5hqPdNvSetZ4jGD9ooOa4C1vH1qFF6j5QRCWGCOJW3mCmVVcqRC0fW+/VtQCJfbUYs9/njA5a5mT7hZ6LfndDiwVnCJr3t2eh54ygSOCH1QEudddSDUH7JDu282INhRidZ69AZy3pqIK0vYkj8ARIsLJh1kJ/5KSCZ3SuDS9mZcf0l00VlTT/fm8kHYBpu8FXW0sp/QUmnXXLqKNY+PBIBWd5pjeMtbbLvEOLbtEw8nfpVHGwop14sh1HSA5sHWMaY2AEEKPHt42v4xcSZxI1XnQwYomlxLarr8PuCnccp+R0tEJCJtFH7Q56AzHFh3wwgmAQ1Azylzvs41fUYY9H1txo+YlVsV/+H/LydPObVBlMxcUTuoGtbtg9VtXaq96NqhadT1mcrLqZ0tLqY6XOCxxc2XL7I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261102130727099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(261022075727099003)(261026140227099003)(261026121527099003)(6133799003)(261022105027099003)(4143699003)(11063799006)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aWd4V3dselpNTEVpekRGNHRCOUI1UkFDR2VGMTFLcTc4ZDJBVk1ORDQ1YnZV?=
 =?utf-8?B?UjFRN2FPL3AxNlpkVzQzZU9MMjdIZGNlQTJUaFhYS3JWb0NXNGhtRkNaRlpN?=
 =?utf-8?B?ZFZueGw1ZTkxTG5Pd2FOWkVkYUFldytWaUlCWXZHUFY5dFVXdXA2Zkhodnpp?=
 =?utf-8?B?Vy8vZnJ2QmlZY1RZVnJ6ZS8za2MwY2VpN0tBRExZbVdTcUpPcXY1d3RUWTFx?=
 =?utf-8?B?WnRFQ1ZGTEVKMnpyMXBqWjQ4WUQwbG03M0Z5dEczRUg3SGZNK0t5MEpXWjB3?=
 =?utf-8?B?YXk3UWQwOWR6TzNUOFhreE5BM0R5bGFZYlo3Mjh3dkxhY0tES2JZUm1hdW1o?=
 =?utf-8?B?ekRBa3FnVXM1QjVhRDZPbGczOWIwZUQyeFl6ZkxJcXdoTTgzSURNMnVsNU1U?=
 =?utf-8?B?K2ZCb3RqaGU0VlAyUTJCU05Ja241M0pPY3ZDTnkvUW5rZU5TMldGZEE5Q3NW?=
 =?utf-8?B?czRFcnN6dVNOdWFJNFF3am9MaE1LbFhkT2srWjYyTFRxZ0VQZEZ1UWVFcmhR?=
 =?utf-8?B?RGlwc1RMbkR2cElySmkxOEF1ZW1sbEJhQW9GQ09QYnVnQXhPdmRocUx1MDdV?=
 =?utf-8?B?R2lRRVVqMzBFNUF1aUJXQUkvamE3M3pFUVdiTi9PNjNZei90WDN6N3dPS1oy?=
 =?utf-8?B?YjFIdWo3Smh1dldiWWQyUURONlNuRDRvMmVQMCtyN1JrbGhIbkdaVXdldGNu?=
 =?utf-8?B?eUhmM0Z3eExXVkdWc0YydzF0SUUvYk5va0lYSG80KzNTM3JWK3pYdUxtWFhG?=
 =?utf-8?B?RnpRZWZFY0FLY3llWGZPK3M0NEFCR2grT21saGlxU0NaczJTdXBLc2VEVWtP?=
 =?utf-8?B?bnFRRXVhOFNRbnR5N1ZnZU84T015MVJ0bE9XbFhOQ3crdnhKWWZwTE80QkNO?=
 =?utf-8?B?UEJkVUVuSTZxQWp2MnZKdEJzb2xvbXB2VzhJcmxMTGt6ck5xWGFOQytNd3dM?=
 =?utf-8?B?aDYveERMNm5YcGJ4VDArZDBwTzR3WjM1TUFmMzVhSUVHWHZzRnpOdUx1dVZn?=
 =?utf-8?B?aFpmSk56WXk3UWR0NXl0UmlmK1NLdjRSOXNoME1RK1lpd3draXlaRC9RY0JC?=
 =?utf-8?B?UnoxRkltSG5nejM1MjExZy9GeWFVQkZaR2pHb1VWOTFzYVVlUjA2djBhMmF3?=
 =?utf-8?B?VmJwWGNoY0NWSUxOc1JQOE9PZlI4djFhVE1wZlpnbUY5elNsYjl3YmkrcENa?=
 =?utf-8?B?eU5wUnJpRmlXWHhsR3gwZEFEZ3h1czR2Zmx6K0pGcmtQS3dsdTlBWHEzWEdq?=
 =?utf-8?B?SDVBNFJ5RHpraWl4L3FpaTlmVTI0MTdYT3p0dUNpd01rdzJVSUtLR1pqWmFm?=
 =?utf-8?B?S2JrTk9sU3l4RkRQdG1qU3ZQc08vSFJqZWVOYmd3QTlxZXB3bnc4aVBwS0tx?=
 =?utf-8?B?ekE0cWR1am5vVnErVDI1T1pLL0tCVXp6MTJQbEN5OWdIZVpZR0xyVWFIckJw?=
 =?utf-8?B?SzdWbzhVdytOTDYwbE5kZHBKZ25ONkswaEtQYSsyU3dLeGdxZXdPTEI2cllq?=
 =?utf-8?B?Mm4vejJHTHAwNFVCdGdzdHVQSDZBNk9sMEJiSWZtMVR5UGNoMHNZdE53b0dN?=
 =?utf-8?B?L1QyWkNwcUhYUVNKeUFIa1ArcjM1VWVFZytDWG5tTzhBeHJxa1RGNnoyMDFp?=
 =?utf-8?B?dURkZy9acnJTRDUvbmFEVkZtSXl6OGVJd202L0xJRjhJMkNaZzVPS1NaNExW?=
 =?utf-8?B?cHVWcTFIc2Z3R1FTMEplNEdod2o2NFNMaFJpNFVIQkdpVkRvZXV0ZWJ3QVZz?=
 =?utf-8?B?Vm5DSDQ5bUtZMVZGQ2VvZ0pGWVc4ZUdNdzA2SCtYVkhac0RlaUlON0Y0OG5S?=
 =?utf-8?B?UHZTaGpJVTFwWk9ISDEwM3p0OE9YY2ZaRmVSSDJEVVhCYmpIZGxBL2hXWmVX?=
 =?utf-8?B?WjFscmNjWGd6dDlIb090VWZWR0orT3FPYlRDZlJRR2ZNWEU1UlNqVlRUT3dX?=
 =?utf-8?B?S0hVbTJ4bUpYSFlqeXNvZzZGbGtTUWROdWZmQVZpZUJzcXFPcFl0aGwwRWlH?=
 =?utf-8?B?aXYxNUVnaDlYZGdhTzVxSkpTYkt2TjdxSG9sNC9nenF3Y0RPdGI1RDVZRXBV?=
 =?utf-8?B?aTVydlFIcW9UUmNQV0RqUFprOUhQcVY1QS9zSTZDL2ZkcFhmcXdJRjBkUTNl?=
 =?utf-8?B?OTNycnFDTStTc0t4QWtFbGdiRHYvM3czdE9mcGpCMTZVbGVDMU5TcUJjcVF1?=
 =?utf-8?B?ODhkNWxGb3h3TmZCU3RoQmxMMmhWRzB1SFE2MkVqZXBrb0c4bHdzWCt2TEh0?=
 =?utf-8?B?UEY5NmxSVlNiUzlSa1JVMzdscUFXUG9pbmZPaTl0aEV6OVJjWmxHelZ4dksr?=
 =?utf-8?Q?meMfZJYYiNg9wh2eCE?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b0d1b689-b74a-4347-6690-08df5a95cb6c
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:25:52.1140 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FE15HaVtZ1LQLTfLobU7PzDV3QBit186sGhKe4tTmrFj9SZfnDmHBNiehpbkfVtv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB827618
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 18:16, Tvrtko Ursulin wrote:
> 
> On 14/12/2026 16:32, Zakaria wrote:
>> Hi,
>>
>> It is already known on this list that amdgpu_ttm_tt_get_usermm() returns
>> NULL once the thread which created a userptr BO has exited (commit
>> 7a56d929dc23 for the user fence, and the review comments of 25 November
>> and 9 December for the bo_va unlink and the placement change).
>>
>> The checks which refuse mmap, export and pin of a userptr BO use the
>> same test, and I have not seen them mentioned.
> 
> Those are among the ones I am fixing, yes.
> 
>> What I observed, as an ordinary user on the render node:
>>
>>   - a userptr BO is created with AMDGPU_GEM_USERPTR_READONLY over a
>>     read-only mapping of a root-owned file;
>>   - after the creating thread exits, DRM_IOCTL_AMDGPU_GEM_MMAP and mmap()
>>     of that BO succeed;
>>   - a write that goes through vm_ops->access (ttm_bo_vm_access) on this
>>     mapping is copied into the file's page: 16 bytes chosen by the user
>>     showed up when the file was read back.
>>
>> Tested on Ubuntu 26.04.1, kernel 7.0.0-30-generic. I did not test
>> mainline, but the callers look unchanged in mainline and
>> amd-staging-drm-next.

Yeah, that problem is already known since October.

>>
>> Tvrtko, I saw your mail of 10 December about converting the call sites
>> to an immutable flag. These callers may be worth including. Until then,
>> would replacing the test with amdgpu_ttm_tt_is_userptr() in them be
>> acceptable as a small change for stable? I can send that patch.
> 
> I removed 11 amdgpu_ttm_tt_get_usermm() calls in total so far. Just did not get round finishing up the patch yet. But it may be a good idea to fix the most critical subset first and push to stable. I can easily rebase on top.

I wrote a patch back in October to fix this, I've just send out this version to you two. Maybe it helps.

Regards,
Christian.

> 
>> I have a reproducer, which needs no race, and can send it privately on
>> request.
> 
> You are probably not adding any security by keeping it under wraps in this day and age. :) Anyway, I am not asking you to send it, just commenting how the cat already was out of the bag for a while.
> 
> Tvrtko
> 


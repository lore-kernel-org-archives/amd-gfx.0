Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3AF606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 18:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=F3+knORC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B95A810F95A;
	Mon, 14 Dec 2026 18:41:44 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012063.outbound.protection.outlook.com [40.107.209.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDD1C10F92A;
 Mon, 14 Dec 2026 18:41:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PlbrW+rA6ZuwMERaEPEaNrA+nHgEyb7MOOxk1O2fjD6U+ZutqxVI06Q/BjYZt36YNTO8zlh1qeBLXXxx19WGNSYEcyH4o5SUEppPSQEA4l5DCh6KyctbFUCua6NoH52aSrpb0ybQir6nu7/DGDoZjKQ4bx0MJ+Z5JVb/r1jaXJEzUTY4dAVYUKQZn1PCI5N2ZU74eoZK2jNpPmkASt9DtreTHqv/HhawQTvY3ZpnnaCd2DRQYRkPLQuBPC+uEyZkkbLdqRv9P0qXq4it0dwT84f3+Uy/NxThRB2tXDX9DVmfpJArHIGoHuGxWIgv0UIwMxarbkhsBeiLlBsyhshhGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h0Ll8mslGG447Y1FEVn+GnhqrpW/n2GjZfOEp6TpHaY=;
 b=gHKvgtKszVJEPdq0kBR54LcFU+OtbSbTsGsH1pqELhRneBRPHV2zUcEXn/wBICmUiMj/3EE3lnCUjy1FH+Z3IUBEI9JBYuMM0bd2awlaiquGlZYqmrKgOyesg1i9lx1tlNgthpNror9ASytHaGktO1kWRKpcA4249mYan3eIWWgwr2iZMkhmKxQaCG6eG9ywL0+SpxIbVjIBcKFPvJV/AFzC9lwF5ri8h3uZULu2m0OmaggjWHtZ3Hgu7vpCnEy35WMx4eA/O0vudrsuvoWt34S0HGcdV10sBwb3ekNvAmNQK5WbkgK5jslJAVLyNId6FthGsG690kmDcGftiVRnBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h0Ll8mslGG447Y1FEVn+GnhqrpW/n2GjZfOEp6TpHaY=;
 b=F3+knORCNmBhoVq9e6XkP1pBRmI2CYCKX9X0d2K9sQpJS1YXnT8tG+sOnuZBL8p/19vgQvZcZfsfQ6Vtq/yKJHzZbfm/TyDmfA+cj8CsSGDaE/EiS/0xMEvET2ioCvr5VhWccWSHgW0TCvc1tTZ/jV8GQrWbcWz8iKhFg55Wspw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS4PR12MB9819.namprd12.prod.outlook.com (2603:10b6:8:2a0::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 18:41:33 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Mon, 14 Dec 2026
 18:41:33 +0000
Message-ID: <ed850bcc-6bde-4849-b6c5-148f1ace2fbe@amd.com>
Date: Mon, 14 Dec 2026 19:41:27 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: don't miss job errors hidden behind later
 queued jobs
To: Craig Andrews <candrews@integralblue.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, ZhenGuo Yin <zhenguo.yin@amd.com>
References: <20261213193223.66958-1-candrews@integralblue.com>
 <171d6572-1b25-4f20-b46f-014580e56b83@amd.com>
 <a5fdb0a0623556db6529a08008e79d2e@integralblue.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <a5fdb0a0623556db6529a08008e79d2e@integralblue.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR3P281CA0188.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a4::20) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS4PR12MB9819:EE_
X-MS-Office365-Filtering-Correlation-Id: 367e494a-d22c-4b68-2cce-08df5a11e019
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|22082099003|18002099003|10067099003|261021121427099003|261009223027099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261022075727099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: 4me9mBBhHUE0gBK8rJfMIlNkVTYnQg1zAuMtiOWDLHsF4+8J5Wn8nUtNWNko/bfR8FZ8DEGcVBcOs83MZqytYpz1l3JxxAAoc7iI5vvZjhqtDK82rlxWQUQb+X2DNvDkLHXwZIMeqIpiJhoQWZF97qpVDyuwz1Ae+y9o6fKThowQsq+2OuT4UM8zohQL3vkdiTXIKNA/hmQrK1cRA34zHdjNCK+aoN179srQ3BRDY7fmfuLTrKQ0k4nmuArRcBDO6E+86Ab1dK4cBi3G0DpBVrY1KVUiLZB8Hvt2c7LuM0I+ddY5S8cZI1BfBLGeyt8ZUfs8dlZjnTTHw9eGCVZ1zGFvT0g43ARuMOtyGve9DnovAYFwHCprv/aQ+dy49reCXRoXJ66SgWh/oKatdUcGetNnKHvbJ7RBIBZcJrQbWWzC2/OWW+W6x5NteTxxGj45x0/X1RaSzZI4xYeczJMtRvFoOHzHknBoSdksehWR09/MbHa3kQ2+ABwMPtCHA6lJRxRYZWfbs8nXBGjIwri6oxsMTpLsFwEGwitMcakJLyMkIQ3LNYJJKeCXr/7uI2hNNlQ4bYPKyzz0HvbuAk8ipYZiwsjggCmfNSxm3iU+iOyL+q8dN7NrPBjJjq6xJxGW
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(22082099003)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261022075727099003)(6133799003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UkkvZWNVaHpNRWdDRitQb01VRVV6anBlNnZST3pyenZWaWwvUDVVMXdaK2lr?=
 =?utf-8?B?L3dGdzAwcnZad3pabEU0eXI0SXp4cjBLMWJ2cWlEL1ZyVmFobnZub1gwZ1dO?=
 =?utf-8?B?dkVCY21RSVFFdG9iYmYrTTFPaVR1VCtyRStIUXBiUUdUanJNUjQ4Wkk5OXBp?=
 =?utf-8?B?ckxpTS9Na3ZNUDBmL0hsYlp5Sk1YblM0a3htaEdXQmF5WXEyMDZHK05Jb0k0?=
 =?utf-8?B?Ykprc2VuaHN2b29yUnczaWNhdlJnUW5BRUVCSzZjME4xMXM5UmloL0Y5S3ZB?=
 =?utf-8?B?V1oyQ1JjVWg4STh6aVFmMUtOcFE2amdDUTExTnFYTjdZNlJwR3dZaG9UZnVD?=
 =?utf-8?B?bWFOaVROY0x5TmZsemNvRE5NSzVZN2tZUWMvUHhzeFg2aHArYjYwL3JxUHMw?=
 =?utf-8?B?SWlKRjVzVnJZWmtOdHlJMnVEclhhZkNEb1RFR2hCWGtQWklYanh4SUpRNENX?=
 =?utf-8?B?TUNyV0ozREF1SXNiSmlYNUV0VWF3VjFIVmpGNGU3eUh3VXdFNlFmVVJiQnFx?=
 =?utf-8?B?OUlDMFJHUnRMZ2JRc3ZMcDEwaEdqMDJZblJpSUN6c2p4SDQyclNQUlNMWSsz?=
 =?utf-8?B?WHBoNkdVdnJjcGE1cnFMR091ZmFob1JGaGUrL0VQT3lTTFRQNHRPb08wcWRw?=
 =?utf-8?B?TFpHV3lpL1FBd0c3cmtDOGZQSTNHZDRYR3d0ZDU1Z21rQmFCL3JvMDA5aWhH?=
 =?utf-8?B?YjZYSEpTVXZBcEFRU3VkRU94dkV4TkYxTWlrWVVzZWs2UHA3TlhGd1FMUnZl?=
 =?utf-8?B?NXBENFlPSHpXVnM2cllGNU5ldlhSeFRYMXZ6T3FhOHRpVEx6aFRSa3UyeUJ4?=
 =?utf-8?B?Z2M3LzRpU09aREdCc05uOCtZZnQzeit4cUxaU3dyeTJEZW1vYVAzWGN2bzBS?=
 =?utf-8?B?YzlEK2ZxMjVZRWJkckxiUzkxc21FOUNlNUk1Wjd4L29Dc2FkdnVtOWk1cG5E?=
 =?utf-8?B?NDlGVVNBOXBkR0N2b2xoZFF5UUNkUmlmb0MwQWZsbWRYRHFQMktybGRuWnU4?=
 =?utf-8?B?bHFoRVc2UFZIVjN4dWhhdU03SzFsY1VUQWtTSXJYMzAzQU1FOU1WLzZJeDk5?=
 =?utf-8?B?ZHVCa2R6RUhxeldNb1hhbG5EbUpGM21zelV5TlE5cU1WcXlsSjFxNm4vdzda?=
 =?utf-8?B?dFZEZTNZQ09qNDg2bGZtWjR0cks5MnlVTnBhL2ZVYldxSUswQlR2eEVZazBu?=
 =?utf-8?B?dkoyMjRhUWpvV1hCaDBTa2pySmFQM2hxT2pya3lES1Z4S0NxaVlEWjBieTFV?=
 =?utf-8?B?SmEvZ1cya3RBbjNCR1hpSmpKMXYrMDJZZERRS1pNSHRaSXlob1NEa1g0Y3o5?=
 =?utf-8?B?c0dLelJ0NWpkaXViOFZOSXVSdGJzcFN5dFNtbjBtcnM5aGdSa0hmMExSbmF0?=
 =?utf-8?B?T3FNTEZxbitJeGxpRmxFamVaRW8xM2dtRzA4N0pabXFmQUh1MGhzdnk0VW9R?=
 =?utf-8?B?QW45Wm91c2VIU2tsUzRzczIrZ0piSDR3WVVadHhDaHIydFZRazdjRVFrK211?=
 =?utf-8?B?Y21td0FkUUo5Mk1JeUpDK3FrVmlpMFJscHVUWUtPN2RKK0Y0d1RkY0lMWUIz?=
 =?utf-8?B?NEpNWU5JWkY0STlpMnZ0clFhT2RyKzJJOTBHNURGR3NUUDd4R1BLaVUzaFdC?=
 =?utf-8?B?VSt5WUdMTFh2RVlYM1VlVldYREhpSUtCejZ5cmVKaU5SdEJiemNNdnRtd0RG?=
 =?utf-8?B?WlNQZ3dFMDhBRW9sN05lNE1mcjgxaU5YSDZaUXQxbFFZenYxOVVuVEpoeEZz?=
 =?utf-8?B?cTIyWlY3dzNpWjlGVEhSTWlYejZud1hZb1VPem4yME5QTmwxYlk1SjR0eiti?=
 =?utf-8?B?L2VRWjE2bWNncngxenFUQjlDRDRLZzJHNU16UExWOTg1OFVMZytwY2JIS0U5?=
 =?utf-8?B?a1laZWk3clU1SFBVdk5jTDlTRXdMMnF0aTI1cXVhcnNOb2puT1lSZTduSDFv?=
 =?utf-8?B?ZGpGZmdMaDBXdFBoYkFHc0k0ODd4MDhKR0NzWGFwOXhLVzRhYzNTUkVFbmZ6?=
 =?utf-8?B?ZTkwTW1qaUtVdCt3S1NhNUJuSlpZejhPKzJ2RjVzYXFvbUdqb0NRSzdlSUht?=
 =?utf-8?B?RktKR1A2dlVvczlqZzdSMGhwNUpuVDVPTzZXc1p0bElQb09hRXBFalI1VlN0?=
 =?utf-8?B?L0czSFFIbk1zazlaamxxTytiQ0l6Vmh2MGJBdXZiSk9XREgxR2pzamRpOVoz?=
 =?utf-8?B?d3NGQTAxWXIxd3lBVVhoakFkVDJEZFNYSW40TlVvR25lSXcreVM5Tm1wVWtj?=
 =?utf-8?B?UmJhYXlSOVZ1d24xWGZ4ODI3cW5OK2E2VytNMFJncXpUQ1JsWU5HMDBUSjdX?=
 =?utf-8?Q?r4drcYJi6wFfbZtW9v?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 367e494a-d22c-4b68-2cce-08df5a11e019
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:41:33.2859 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: InnqFDCPgI8adJKYrNW2T3SEnfiXmx+bQmL443UMq5Eiga5gVqTGZelarpiCjGhu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9819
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 16:47, Craig Andrews wrote:
> On 12/13/26, Christian König wrote:
>> Yeah and that is completely intentional.
>>
>> And error on a previous submission bubbles up to all following
>> submissions and results in a clean tear down sequence.
> 
> Thanks for looking at this. I agree that this is the intent, but the
> bubbling only reaches jobs that are still in the entity queue when the
> error is set.
> 
> As far as I can tell, the propagation happens in
> amdgpu_job_prepare_job(), which checks drm_sched_entity_error() when
> the scheduler pops the next job. With sched_hw_submission = 2, the job
> after the hung one is usually popped and on the ring before the
> timeout, so its check sees no error.

And that seems to be the core of the problem.

> After soft recovery that job executes normally,

No it doesn't. Soft recovery kills all jobs from the same application, e.g. all fence in the same submission context / VMID should get the same error code.

> signals without an error and becomes
> last_scheduled. From then on every check sees 0 and the error is gone.

Thanks for reporting this, that is highly problematic.

The next fence should get the same error code as the one timed out.

Regards,
Christian.

> 
> The repro attached to the bug shows this on an unpatched 7.3.8
> (RX 580, compute queue, default lockup_timeout):
> 
>   probe:  long job, then one short submit -> VK_ERROR_DEVICE_LOST
>   queued: long job, short job queued right behind it, then a short
>           submit -> all VK_SUCCESS, the long job's results are missing
> 
> In practice this is what llama.cpp hit: Vulkan keeps several submits in
> flight, the soft-recovered job was always followed by one already on
> the ring, and the app kept running with silently wrong results instead
> of getting DEVICE_LOST.
> 
> https://gitlab.freedesktop.org/drm/amd/-/work_items/6294
> 
> If scanning the entity's fences[] in amdgpu_ctx_get_entity() is the
> wrong place for this, I am happy to rework it. Just point me in the
> direction you want this to go.
> 
> Thank you,
> Craig


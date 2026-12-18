Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2038A606A6A1
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 15:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NuYWnDFG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADFC310E736;
	Fri, 18 Dec 2026 15:09:00 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010041.outbound.protection.outlook.com [52.101.56.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FF0E10E736;
 Fri, 18 Dec 2026 15:08:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ER2jTt05OifCao1yDwSi3dKdwtHDLmK9TFK2Cgm5owqHHznJ5303cQyKVFKToZZMsp+QzTuYgGIAVIYQ9XqtzbI2hBlAqTuIuNzPKu4JTE85AGEyf3cEZOAJR1fN3j/0RSu29Qn7CzFAZ2AAVAju2+8NUAfF4s8oLoX68HRx91XpObYus/PFAyLqRi95wC0KWMJZF5829ZwkrP4/byp5Anv/HqaDbU+O9xWJbM1hGEDX6TcNimSssSoHeapo4owQkW7ylwzjzVDqU6iiYCehwbUSdDP/9oCm2VgodEPxYmdAYkqhPio460hiS5jri/qKfgVlSh6EqkZmeWHCl40qSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1RPPmCqQTn/uLjjvODOobl0xt3gm1/7h2XWHpd4g1r0=;
 b=NSjJgjV5f00DksywyETlzhx4Xj3HqMiMJ2FfM/h/7sc903pKYREn+zyn1IDSXcY77Hstk+QrFoBPJ8Ndz38FQCtriygENOvYig/fWRuM3gbS9g4ZK5S87zrxrCbdBh9eNwgFZ5yAlzhAwH0eVc+9YM3k4vcoXHD+Qh3NvgJvmV3+x+OZturNA/9Y+3qq11Pc/C8z8YnH222T1E5L6b/8ahp0kaj6boGerNhm+BsW1AirHR18tuflG7ZSJ42wElmSiHr9x+i9tSaZl0y/X00fPYFAL1DmN8UEH7NC+vhl0JxY/zg3tp4ilei6OWDskEh+1EBJeSs2AabU/qIoIeF0Qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1RPPmCqQTn/uLjjvODOobl0xt3gm1/7h2XWHpd4g1r0=;
 b=NuYWnDFGlmtmcZEG9mfieJGbcksizNrHxcCfedK4y4lsfL3e9y4gjszrUTu7H1YLStd2Ex8XBpAtqmW5DUsXTd0+AR5aqBDMqXoqJw5PdlQQHvMkt9OOpBQRYLDD73yWimVN6PBh4jYe1zSYREWP3mwlgWjMQxQNpG9dO2RkeUQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SJ2PR12MB7918.namprd12.prod.outlook.com (2603:10b6:a03:4cc::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 15:08:46 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 15:08:46 +0000
Message-ID: <769494f9-990f-4828-a6c0-c85ab914cd39@amd.com>
Date: Fri, 18 Dec 2026 16:08:42 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: keep GTT-fallback per-VM BOs on evicted list
To: Kyle Bowers <kyle@eski.dev>, Alex Deucher <alexander.deucher@amd.com>,
 Natalie Vock <natalie.vock@gmx.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261217-amdgpu-vm-gtt-fallback-v1-1-14dad87f7155@eski.dev>
 <ee0c099f-a75b-4a78-b3d1-28559e64b957@amd.com>
 <179760386298.2495166.14549163100744155288.20261218-amdgpu-closeout@eski.dev>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <179760386298.2495166.14549163100744155288.20261218-amdgpu-closeout@eski.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0189.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ca::14) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SJ2PR12MB7918:EE_
X-MS-Office365-Filtering-Correlation-Id: ba698c77-9006-4c78-c92d-08df5d18d017
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|11063799006|56012099006|4143699003|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: s1hDQJXRRBsksjMrVS9Z+Cht9qrxXtF3qcJ5OwXUPfcP/4L0K6IBzcywdLiPBiL8B0lBRzT2ghhZILSIUxetM3LV9QZMuJZ4/sLk3/3GdsdXFdnYLoeQrgfpTB1fPJ1m8ld6MxMBVkJEPf3zwY/qgal8017fNYDhXzYx5IPCnJYDlfygOa27cN0SowD585gxUt1zKOafGpTwqYvuevvtvslJxTWNSVB+KBnclp8MLrMkK2BbWZzs8ZB0AhcQm9Ne4YyMEegpQkX+3/dpDz8inQqnxlA8u0NDUrCt0Lpd/1nsmBo/mGNn6Qmgnz9D8RTzZLYMV6vhrZt+WaQ4UKMjRjqBCxS0/fzFtPOjMb2q10PcgC6QaLd1lfzjMDvKQmF92ihxvz7QJ41+sZ4PgqmWUAPkET/boxyHFMAW0TjFvFMEMBwaPi6HW0guPx8NGez8csU2000KE6HB6ufQNPe1FOK8m8eAldwkR2g1KP0qzvAYgrTJqTj/dhZwg/K75dL2rGG5o3LDQBzD9mRRMmArOujzLSbHrh/Ma5n/SxJX9+bZxOIf05ky7gd2lOeA2mb4R81lEaXgR0cEvV4D9uWPUYqFKZoOfoQBwtEOIy+RFwoyrqVz3iTlRYBScB6A9GQIHeI0c/wtJUmqWqiseaEKh5h9vSQic+PL4Rb8kxRQwJ4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?czI1Y2J6bU9DUGdQck1INHdNVUR0MHFtQmcwTjMzTVMzY2RvU1ova0hoUjQr?=
 =?utf-8?B?TFF3OWRTb1N2eGttMU1xdkVuQTdKd09hT2I0eTUxMDZBNVE0enFNR2NuVzQ2?=
 =?utf-8?B?MXo5L3hEcjlBVHYrOWNGMGRYQWw3MWtlQ2lCa21nRzh0UklqSnBnU05IUXR3?=
 =?utf-8?B?TjVLZWdVMDk1STBXVHNPVnJ5cVBTQldOTksrK2Y1WVIwaGVoRE9HSlZ0Lzkz?=
 =?utf-8?B?ak5tWk80MG02UU5qajN5Y1E4ejZUeUIrM09QbFVSMW4wa1JTNXNQNjhNaExr?=
 =?utf-8?B?eXhobCtmNVZ1V1Z2citmb2FZekk0UE40NUJIdUxSbVl2enZRMjJYL2dId0lM?=
 =?utf-8?B?ZHZpVXI4NmZMVW90R2UxbmVRQ1BTQVdhWWthS0U3Zk5PUkptQVZKT05uWHE3?=
 =?utf-8?B?akRkYUV4SWRyeHVZRy9lWTZYTWJTVWZZVjdsYkxkY2x5b0lTOXIrcnVDSWdT?=
 =?utf-8?B?TTBSeTZ1NWZhS3F5U1YwbFJVOU1KWUZQUkF2UXYzVHJ3bGxBNUNMMHZ1SnFH?=
 =?utf-8?B?UjR3MDQ3UW5NNXRpeVFxc3F4SFhRaG5PTEFWU2dQUVUrQ3k1YUY0SHdmQTVK?=
 =?utf-8?B?Q3hwYzBzQXhaVlBIUFZxZWpKOUJoemtsb0RkTFRvajZ2VG5ObFJCbGJ2ZlFK?=
 =?utf-8?B?cUwvaW13YkRZMmF2ckN1bno4T2Q3cE54UTNieG9EMVJQcFpjR255cGNWMU1O?=
 =?utf-8?B?ZXM0d3RTK2xZNHpybGpab0xnTmhOZm93VHR0T1NZaHlpU3FtWmVKVmpaQ2l0?=
 =?utf-8?B?ZUlaSk43cVd6MnlleWRMZDE0dWM1eHFnRHR3eHFsQkNiRkIzeVpIbSs1enh6?=
 =?utf-8?B?VEFzZXlBMFFGeHVMekRYek81VXRLRUx2WkJrR0RFSnlaZkxmYjZ4NmxPV1pM?=
 =?utf-8?B?UW5hVzhpRlp3VnJFK1J3YTVCRStEb2N5R042T1dWRmlqVXF1WVZkU041by9Y?=
 =?utf-8?B?UWlmanlGWjg4akpzVExiN0VtQTZZRm1wRkNCa0NEb1ErRk5SbnhCUVoxRkNL?=
 =?utf-8?B?Vm1CZUJhcllOUlVmMVByWVpyTnFXeloyWCtrNWZIZURUc1JjN3VMRGkyTGt5?=
 =?utf-8?B?b0RTNDB6UWNTVzA5eUlNa29hN0p4anc4bktWcWdYbmdIUFZOemdjOGltd0JJ?=
 =?utf-8?B?ajl4WE1CZlZSWDZVSjRKNkRPS3h1V1daUUlYVXkyQjB3alh4NjR6L05FMDNJ?=
 =?utf-8?B?UGtJV3huR2taY3dWLzk5TDIwVGJoeTllQzc4bDJ6SEJuK3gwYXRoZENVY1hS?=
 =?utf-8?B?d0F1bXhrWm90bnorQTdkVlVYdUxPY01xYjJvblRNbkZiWlhWMHRZNCs2Nzdm?=
 =?utf-8?B?WWZLVjdENXFQWUlTRWlFR2V6eUNLeUFYT1doSWR1NjVlWVNaOS9qVkVZSjlr?=
 =?utf-8?B?OGx6YkRwaWRQU0lFTHRBaHZHWm9QR2RUamFKUkc1MVZwK3FSaTVqQ2ozL1hx?=
 =?utf-8?B?WjBEYVl2VzN1R1MzcWU0L1JuR0xwNk5LV2RFWVdDSGJLcVdEc01DQTRRL2dL?=
 =?utf-8?B?MEMrQ2NqdzZrZHIrZ1pacEF4WkdmMnNEQk92SGs2bDhDRkE4TC94OUJwWkYx?=
 =?utf-8?B?aXR5K3Vwc0dmVDVWdEFBRWYvbWRBU2VBazVPOGYwWEdJei9uR3RoSm9MYjNL?=
 =?utf-8?B?Y29KSDRwbFE5UlMxRVo3c1I0elFqaXcvUklXMXE4azBjRHhzaGR0UDFPalM3?=
 =?utf-8?B?cC9Ec2dHTWN0aHRqMFVHU2trd0dzaTdrVnZ4cmZpbEY1aHBHaXhNc05QUGd2?=
 =?utf-8?B?bDVINldzd3JNZzVqWkFMZjhod2tsMFRoMTR1UVArekMraFd4dklOQWNYUkMy?=
 =?utf-8?B?N3NkVzgrR3BYZjVldlVNWWdld1ZSWDcxNlFCSk5ibEE1YU5MRFkweDRHamtr?=
 =?utf-8?B?SkV5MHE0VkdtWkN1ZHhvVHJqQlFTTzhSRlkwVTZ3K3I0U0dDTExzOGRxMTRO?=
 =?utf-8?B?dlhXc3UrYytvb0hTeVhDYzRSeExqeE9UaDBFRGhKRVorZUd1OEtleGJjNzVL?=
 =?utf-8?B?OTNHUGVJMFVpU0I2TVNRRUpmS3M1ajgxOHRwWVErSURaekhnWExEYUJXWHJN?=
 =?utf-8?B?Q0JuSkJuKzNyWjc1RnZpYi94R0NSeU1yVjd2K2I1UjM0NW5Ea24ycGpSM2l3?=
 =?utf-8?B?RE9IbURtSUpTZjRaZWJuUVEvdDFLK3lnY0tXOElaOUhSM1JNb2ExNnE0RE1R?=
 =?utf-8?B?aGVHeDE3bmNldGNSdSt3NGQzS2hnL1dwS2NCZHdPZEc1TlJCM2JxaXVxSit4?=
 =?utf-8?B?czdRZ3pDZnM5VnVJWFdOaUpCSVFVY0xicTlRa2dtOEpDTjVqY3dqSWpkZEFo?=
 =?utf-8?Q?3CDWuIl+XidVfC31rD?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ba698c77-9006-4c78-c92d-08df5d18d017
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:08:46.5124 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wFigjDGZlMCrzkGPamJ3AJa5OzehCOlFTdz9OQKy+ww9Omd+7rGpxaJ5BMOLDEv9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7918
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 15:24, Kyle Bowers wrote:
> On Fri, Dec 18, 2026 at 09:28:57AM +0100, Christian König wrote:
>> Always valid BOs intentionally doesn't move back to VRAM because that causes to much overhead on each CS when there is VRAM pressure.
>>
>> So that here is not a bug but completely intentional behavior.
> 
> Understood, that makes sense given the per-submission validation and
> page-table cost when VRAM stays overcommitted. Thanks for explaining
> the trade-off; please disregard this patch.

Well we have discussed this problem with Natalie and a couple of other people before and it is indeed a performance bottleneck. It's just not a bug.

One potential approach was to have something like an extra state which is only optional to validate back into VRAM when there is bandwidth left, but that means we need to improve bandwidth calculation in TTM  first.

Regards,
Christian.

> 
> Best regards,
> Kyle


Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216C4606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 14:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jyhyhXbt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A1D40113763;
	Fri, 18 Dec 2026 14:46:20 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011053.outbound.protection.outlook.com
 [40.93.194.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8516113752;
 Fri, 18 Dec 2026 14:46:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n0wJH8oceBCBHwPK5t9AfNELejfJqn4tC+ODT/f15vtUJfpY8i2Hnox5+BPN65HjK/8KJ2uepG/S8XmI8Qx/SaQ+avjp8wL7k83T5EaJUnSK5e3hjJi2KEeL7tBD9EjgW6dce8RRreLO8o/igqtX70uZIzvWAqpS6Mi1ggehYzq+9RKTguUICgKt0RjszxrvhSf6tdG+dNWlCFsZJMo5kC//s8YN58bfvJwlT2Ki9OLo00Bo3WeprMDusUoKVcDeG7xBmCxpNcFLQjvTBLMZIKOULWbDdLzStnHWOdZp+tWwyQvptWV6+Y6DlAmPdRkgrq7dmv+Rz7ywil8aq2K53Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6zsVmIgtfOq5gqqjaAmK3BaG9sKgz0zVZsq2eB780sg=;
 b=PtBm2WfLFjaN0315wt1TRxRK4ef0mkxMWPsPda1N3JZ7v/hEvOjUXmgkY0fhmsbHDHlXF2oBmlxxTavTed0uB9+ccSEvNeRxF1WVNI3JI3AF43u//EknYZ1cBkfwRwYneUYC+aT1d61ebRBu6U/gaTHDnNDKSangGhaN45Yc5OLOvHntOd/fltbqiNHh8qNvyr9lx61CJBQxoTiIG1ENBtMsdQO03pZuyrnKaupDP3pik2ylgOdD4UCEz+S2mp3+/2o5XjkdM12w1C1ugaSfHExLENROYZfiadtTwftW6UcIFOvAUhCukjLnsDyA/CWqSskZLJJb6qosuiM6yz0+rw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6zsVmIgtfOq5gqqjaAmK3BaG9sKgz0zVZsq2eB780sg=;
 b=jyhyhXbt8/XnTpwUKJymyAVszdMy7DZHC8nwJs625kv4aOxLkU74CRtb2e+dCI3IUrpg5EQHsuAiGVRuLRO77rGqOKhMtT1dQhJ04ss9fslKhcYbUfrGnvG5X5EjMoEMsh7jiL3aeL3jecegMTGGJBeKFSaICuSxsraLPldvX/A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by MN2PR12MB4176.namprd12.prod.outlook.com (2603:10b6:208:1d5::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 14:46:10 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 14:46:10 +0000
Message-ID: <146efadf-61ea-46bd-ab07-18af0fae8bf1@amd.com>
Date: Fri, 18 Dec 2026 15:46:06 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: release the isolation reference taken by
 begin_use
To: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Sasha Levin <sashal@kernel.org>
References: <20261218011024.1678754-1-sashal@kernel.org>
 <7e2ee444-5450-4f31-808b-710f974e37bc@amd.com>
 <20261218131702.2915862-1-sashal@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261218131702.2915862-1-sashal@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0256.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e8::19) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|MN2PR12MB4176:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ab93179-8dca-4805-c7e7-08df5d15a789
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|261022105027099003|10067099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|56012099006|4143699003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info: CkyxwZTBGLj9p90rPRv63XrAPpe/v59Cpu0kqSL3japwTwHujoTae8uj5mG1sav1JrEwvuiDvlUgrzMJCNS3x5QCCDqRnQrbfUdia3mhnvZCZpyUfwDJA44Gmf0OVSLWezbpAcZSJqIhV6DqzzvxhczTw2q9/ECE9k9P63SvbGv9W+z8VpkNPD6j2i3NFaPdgw/ZuSLHysEKQMfOGPkDbqitPxHHvTC+HpPzo85Zga55/jY7iYRITpttFbZm4vYlZ9uW6WolUi5C6xcHf3FOtyqQcm2VdcQKwHfZfupFVfUMvh4P0Nsb0xONe8MtrNbYYDOa5qMdukNGi3pXZqoLYfl0rjphSZPAJWaYNP1EIrLmznYGtEC/EjYZpohKraKek1UjHKEHDxNnQTUEGr7u3xqJEzKjyIUrL4NKJmDPyicVqMfZylXap8hVW3sqZa+UkapShKiqsVCLJaV8iyHDj/jgI9Om1hsRN8hx2O5oRMTYjpU7PMQ8D105bcMu3SiHEVURgQektzf/uKWvLPyU+bdlsjmvkHxM8H9Uyzry8qqOIIQAbgC2hqfshWv4k5bP+8us2CJLp2wF3g8npmHamLjRmj/8ikjzndq7lVo3CBdZ8/XixNFD/krHLUM4vwnLtB0DxMYxC/Txf2UmnTcCxIldaFKgeTHXN794KeL20L8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(261022105027099003)(10067099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(56012099006)(4143699003)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eGlzTTlLNmFqZ1dmcGZ0Q2hHTFE4QlkzeEp0bG1NdzU0ckNvbXJ3anVheVRF?=
 =?utf-8?B?cEJBN0ppYmsrN1RhbHFXT0V3SjNwa01Yb3IrSFhUZVorY0RSNlhPckVaUHNW?=
 =?utf-8?B?MDhOakRia3JSY1YwSkZyMENDd0N6cDUyNkpFR291WHR5NVdkTlV6MXFLNlNp?=
 =?utf-8?B?bVNMeVFhN0tMUWFLUHhjT0RwdFVIKzJDVVdOTHJkemowQ296amhlQVQ1bVBW?=
 =?utf-8?B?Tno5RzlhSkk4SmhUSWZRSzJKNjZ0Y0ZZaW9vK05lVWNhaDZrQ05ZQjlKdHY2?=
 =?utf-8?B?VGtvZWtDcmJlcnEwWk1zVWl0VVUraGxTMVhCbWZVVWNKdEZDcVNIMlRQZ0Zq?=
 =?utf-8?B?Z0FJeEpCVTU5M1EwQnlSY3RETUpMcjAzQThyUGhhSTBzUkRGY2NjWTMzT1Rl?=
 =?utf-8?B?MU9BOVJ5K0pranM2Q0JvSDlBZEp6OC9NN1poZjkzdDZvUnBuQXpNbVlBNmVw?=
 =?utf-8?B?MUZzc09meEh4VHRvMEx1YnVuamZZU0V5aUYwN3JtN0g3bGN3dHJFQUtDMHNy?=
 =?utf-8?B?NEhhZ3lDdllhM1NsN2dYSzFQbkszS2lWbkc4UDBLTGluelBHSXZQeG5rWlg3?=
 =?utf-8?B?VmI5QVFZV25nM0RRUGZqL0dYMWs1YjZBOHJoVGxiaUtjWDFCVTNib0xUdEha?=
 =?utf-8?B?WGIrR3F3b3M1UkduUmUxVWZpQjllWmUrMU03TWxubWFIdXkwY3NWdVlCdllL?=
 =?utf-8?B?SGZWRnVJaWhiUDNRa2xlM3FMVVdIclFZNSs2aGN4cGdHV1RwL0JMejR0NnFC?=
 =?utf-8?B?L0lHUjA4QzdSVzh6NmZOa0hmUXA3NFQvdVBLcDhnZXpsalMzMllFMmhzdmxQ?=
 =?utf-8?B?Mk1HemxQUElGTDNqZnMrOUZnT1BNQU9KY044NnNtYjBUdk9MZFh3dEExWWNr?=
 =?utf-8?B?c0c1UTF6VmZFT0xnRFo5MkdTTjVSak1RMW85Q1pGOGU5ZitOVjVVU01saGtB?=
 =?utf-8?B?QWx2R2pRV3U2REgwditpMW5IcWs4Q2V6YTZnUHNmMzE2MjRUQWQzci9NWUE2?=
 =?utf-8?B?aUY3eThnbm9UeFpLRDgxd0ZxNjh4ZC9tZUlVYngwS0tlU21PZk5DYWRFWEdW?=
 =?utf-8?B?RW9Lc0ZsbkxYakxhTFAxVHJVTWY2TnIyWlByRVdJNkRqenRSbHpnaHNjUUht?=
 =?utf-8?B?QkpBV2t6ZjVlQzNYQVpVTWN6NlNrcGtBUHE3RlpQL3hlZVgwU2RiTVlYZHJa?=
 =?utf-8?B?RERQNThLZWNhZHp0OGhjSDdHYTdmdW5mM2FLaFQ3bVN5dW9tL2VTYmhab0Ni?=
 =?utf-8?B?YVlEbDA1OTdZRThlNFIzNkQ3QlRtTE9wcXlCS3lRb2ZYdTNxWkE1YU14Ulkw?=
 =?utf-8?B?Z29pQnRTdnFrSGVWQThZNEQvZXd1eFFtSnhmQW5DRnZibThrc2Q5YzlNdFp6?=
 =?utf-8?B?cGlzRHRWbWVRdzZjaU52cXNEM1NGM2dhNEJ5MkFnMzlVYXozSG1TOUY2M0FV?=
 =?utf-8?B?eVJWVkRhejNnbk1kVDdkR2d0TjNYNTI2QTFKYlYrWW0ydTRoME5NeW9rMEhZ?=
 =?utf-8?B?cG16MEgyUmtaMTNnUmVsTVdRem4wSnNMYjdyUFpMVHd4TXhiakJzUzN5Q1pG?=
 =?utf-8?B?TXp3Ykl2NkdmN2NWZGx1am45VU9GVzlLUnVXeGhSclFEVlVrbFJuVkdmOGtK?=
 =?utf-8?B?Sis4Y29WeXpXdllySkcvTkcxa1V0LytFblEzT01hQVpQZVFDV2dpOVlFeDNl?=
 =?utf-8?B?dXpRSzBrN3MzYStOUzk5bVI0RlBDWllxelBUdmh0MUw1NmxhMGl3Y3pRYUFq?=
 =?utf-8?B?UjBpOW5aSHpOYVNldVZ6TUhydnpuNUkwMVVUU0pIQUxVYTh0SkVWZjg3M0dU?=
 =?utf-8?B?RktCY1EyWlVvWXNWOWJJZVY1ODduN1dxWGZ2RXRZdWRvY2N2ZjcyM2QrVko3?=
 =?utf-8?B?RjZPaFVKU3loQ21MOTlBRzU0UWFOUHZXdDN5eThVajN4M3BWbGk1cHErcEpN?=
 =?utf-8?B?RWRMcEh1eHFRdk5IVGMwUytuSjJUODB6cDdNVi9jNDVDVG1TaTI2akFFL1Vn?=
 =?utf-8?B?T21SYnpmYkRWdklSVXdjUGxQTytVandCbFVsdlpoRFZ4TE1yUnlNZzJuR0Z1?=
 =?utf-8?B?TlFYclB5T3VSRFZLWEVTQTZWV0RUN0FQMi94WUlBd0V6Mk9GbWovNlFyVjlY?=
 =?utf-8?B?enlUQ2p6SVVqbE1teCtFY0k5YitBQ2IzeVM5Mjkza0JUUVIwclBOZnRKT2Ez?=
 =?utf-8?B?YXplcjhDRTlQSUlsTjAyU1Bua0xyYkQyTzJkOVhhSkZUeVRyM0JpZFFrNEo0?=
 =?utf-8?B?VkdYK1k4ZXdUZjRoYTlFelU5U21CemM1eTAwRTNiQ0dNNGxsMnlycnZGbmNo?=
 =?utf-8?Q?hKbjLiQ/oFszg1uNpZ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ab93179-8dca-4805-c7e7-08df5d15a789
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:46:09.9234 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JouuhB77nNQvWX45NIVG7fz4+pfS1ppm/WAwIdUhrVAnqBE0bC2SCEd1lraSxbQU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4176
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

On 12/18/26 14:17, Sasha Levin wrote:
> On Fri, Dec 18, 2026 at 10:57:07AM +0100, Christian König wrote:
>> At least the last time I looked the enforce_isolation sysfs file made
>> sure that this couldn't happen by stopping the gfx and compute
>> schedulers for changing anything.
>>
>> So all of that here shouldn't be necessary.
> 
> I don't see that in the current code. amdgpu_gfx_set_enforce_isolation()
> only updates the setting under the mutex and tells MES; it doesn't stop
> the gfx or compute schedulers, in mainline or in linux-next. So if the
> setting changes while a submission is between ring alloc and commit, the
> begin_use hook sees the old value and the end_use hook sees the new one.

@Srini can you take a look at that?

Thanks,
Christian.

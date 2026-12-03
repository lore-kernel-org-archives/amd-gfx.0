Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A75606A330
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 16:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=d+6AmDDI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 468511129F5;
	Thu,  3 Dec 2026 16:42:40 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012004.outbound.protection.outlook.com [52.101.43.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B8651129FD;
 Thu,  3 Dec 2026 16:42:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bXZ/3Q+YDSjZ2nGVC/MD6jwezVXHUTIdBsSwCKNN9JcqD7ldSZEnGaq51YnpU2GtmEJLDvz0iD/I5vluLcrR1vhYwDogXi9i/O+4lnIr3zeUEGOC+jHNqzBf00s9OcI1lgbbbihVU2aMEg3c/AYamIb/2vEn5nTPZXQuxjPeWYyzOYuGRVarMIIVX1rwyYp4B+EdcFGe49Br6LJXo2+zqRNBfcaSQO6v6VcOAOOGoizVrQIUkY+1pO/tj/I9+Fu8RgctYo805c9Bgb0dyeqqsBD1nJTUxTtP3z+pw1QifGWZygLpZ3ucHbbe2ICU1nCqACqIMLfkIDC/JMd+BAg5Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tfVLnDfrQOqKG3YPJjAxQMyjPXECUvj0NRia+Tfo66o=;
 b=oxwK2b5JljiEHcwX9IN0I9fBDkOqQYxkeqfqIZC/tDZ16u4eq0xZKkzs6/rpk0zN+XuYZFxFgLgMqCsKZcozXfhrcjNNineXpERiek5ZXgGFfsBfiaeFWvupU9zO1ptBGAiLeag1ULuW92l4LsTFcuvXBNhj5mmlHnQTxn28SkmBWieCi6Kq2w0NQuh3QcSGZUaWzP9NcPT8yoFyxbrYk7vsPGid4LoJGHS1yH7KVhXPEqGwW2hhpM8CKWHgbPZ+jknIQCAozc/6iktJjJeV3ZpLq08Njm341crAxCA/WgzGTiXibpASrbEtSP3bXuMDzwdoV7JLF83ssI96sQKavg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tfVLnDfrQOqKG3YPJjAxQMyjPXECUvj0NRia+Tfo66o=;
 b=d+6AmDDIREoOgHLnO1f63NbWlEfRzmb+96yj5hQfJwD458QEQZxdfhqDnhDxNJ7xlBOuwhxr+pFe8MefmzZInb+VwaW6FiQnG9ZND4oxKyeeMF/6bL3gHqVbEM12ateON3C5jQXKMb0+SNYuUwLzKMKPI84GMbc8li/H19NUO5U=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by SA1PR12MB6750.namprd12.prod.outlook.com (2603:10b6:806:257::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 16:42:27 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0662.007; Thu, 3 Dec 2026
 16:42:27 +0000
Message-ID: <4b0e4669-47cf-4606-b59e-ca51f1d9fc6a@amd.com>
Date: Thu, 3 Dec 2026 11:42:26 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdkfd: lock event_mutex while counting events for
 CRIU
To: Changyul Lee <lcy8047@gmail.com>, Alex Deucher
 <alexander.deucher@amd.com>, =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Rajneesh Bhardwaj <rajneesh.bhardwaj@amd.com>,
 David Yat Sin <david.yatsin@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261120031917.1708024-1-lcy8047@gmail.com>
Content-Language: en-US
From: "Kuehling, Felix" <felix.kuehling@amd.com>
In-Reply-To: <20261120031917.1708024-1-lcy8047@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YQBP288CA0021.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:6a::8) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|SA1PR12MB6750:EE_
X-MS-Office365-Filtering-Correlation-Id: 566a98f2-c688-44c8-c84d-08df515c6a89
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|261009223027099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261022075727099003|18002099003;
X-Microsoft-Antispam-Message-Info: r1tg7ieeZIjcdVuPHdbaZDMgq6MDgoN5lR/5NV26hHl/AqbD3Tvm5i62L8kluIIhi0OhDYDTsgWNVnJ+CCw1Eudbfbce/NhPwxVws2DRdt1ELfClxO2CBVi19ubSfpEwjSM2V72jbLgRW00NEyTIesNetoyeyjeL780vydb8l8cusHiIZ7OtuLtIz6lEWkfH3fl5milGTom1/gKBllrxZr88wAjsxTtBU+OoFsfXwpy+0ob/OczB8EfygVt+YifimcTO8W0JEsvtedrOhP1Oxt3QvPMw4kRYogn7Qa7pteodJq0mt8WXkjU/5l5S/DwNhUfZK0DFOrC3Pj7l12He9d5pbeyVvfRP2xRe8iCivWy6TbcovhU+XK0dHNnmpQiElV8QZ0GYN6yl8GK9DiiAv7gPu/UzNmO7/MFE/ylPTnZXBPNInJFjfDc1R8khips5hwKt8095Ko1eQzpTxlfAi0JDFGCMpts7HSKvRUrUjz65fy9R8e/IfW5ep6UyKlFsvObGlitD2o2VERcCosCLrCFgof1VsQCTr7jUq9p06GTHLXp1nr1Aeo62vCZfgiJGaV4iOcCduTmlqQfkW5cdssagsItKFMuen+wVjMwTrmIIPSOUNYZcS5IpRtU8Stqt0wyNknPrqhr/3sJjNiksivDlhjDCC3CXgvDXHbo6+50=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(261009223027099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261022075727099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QVVPeUZoT3pMaXpTOTk1R284d291bmNrOFQ5YVoyc0JYV0xJTTd2ZjU5NmRo?=
 =?utf-8?B?eFR3N2tkWlJDU285SUwvdCtFWHFxMWtTb3Y0TVBBeFdvWmtCUllyMHZFZnFQ?=
 =?utf-8?B?NWYwT0NmemtOOUltR0RLV3N4QWM0U1R6dERrN3gvdDBhclBRSFJQQUtZYW9S?=
 =?utf-8?B?QkloWk1jeWNLNlh2YkhPekdEYUhod2Q3dGhLWk16NUdadkd1YWhHM2RPd3l2?=
 =?utf-8?B?Q0VZTWhqMjYwSjkvT1ExVmJJUHhEd3dVYzRDb3pvNTZUeHdUdFF0T0M0dDBD?=
 =?utf-8?B?NlU0MWpIcWhKL2NuWGRUVkJvQnNEQStxUEhBT2lFcGRtbFgxTDJKTk5aWWFQ?=
 =?utf-8?B?UkNSRXRKQ29jU0tvU2QybVhGcjlBbGJFVzk5ZU82anIwalV1YWdqVER5R25q?=
 =?utf-8?B?TGhMMG91R0k1Sm9OK0phMFlXMEc4Mmp3M0dPWmV0Mi9YR2Z6UEFsN2Jqd0JO?=
 =?utf-8?B?aksrbFNXcHA5TDBVTkFpNmpOOVY3VEErSTFscWVwU0NmWmJaK2hzZkNZRzFB?=
 =?utf-8?B?U3pJUktKYnhIMDM2QVd3SHhNWTExdWU1R0JDb0tZNXdhK2pDQmh0U01FWUIv?=
 =?utf-8?B?aklKL3JWR3RTQWNEMlNoYVk5R1poQXhvcW9NRXNYOUJXOVlndm5obFlQY2R0?=
 =?utf-8?B?a0dFcGtaYk1HamJ1SmVDTytSYnAvamZ2SThGeXZxMU9mTkw2NTV0b2VSVW1Q?=
 =?utf-8?B?dEVnQW81V1o2ZHJzRDE2dllvMDBPekIxOTRHQnlWVDQweTRSV08wZjBvbDFk?=
 =?utf-8?B?bHN4b2wzU0V0QkN0czQ5TjlFUnhiZkVmUzZCNEJVQ2Qwei90LzJvUEJjUEJV?=
 =?utf-8?B?UEE2ZWRFT1dGV2g2U09kczJ5S3NCLzdaZmdNa1R1cjhTbDlWZGg4aWk5NU1o?=
 =?utf-8?B?NWRGY0IrejBkWXcvZkFqMHljdFFIZXFPd1J3ODBPZjJwbWo5RXZxeUNzMGhy?=
 =?utf-8?B?WFBhRTJUOHErRXQ0UGxETzRveVc5am5GOERJVk01T2hNTHhYbmpUaUlCdm14?=
 =?utf-8?B?bzZ1K1NHZlk4MHpwU2dDRTVmdXBEczZQOU43bmo1WnBqL3p6SXRTU2pvdTJz?=
 =?utf-8?B?MTlFYXpMcUVEZk5pa3dZcStuaXcvMnJ4cTl4WFlZdkY3T2ZzTHpnTTUzS0dN?=
 =?utf-8?B?dDBGMVJQQUhmdTVRLzZ0ekNCSGtpaUhNTnNvRjZSbHBEeVBLdlozY25Zc0xl?=
 =?utf-8?B?aUVNQ3VkUHczN1gxSE82R1pXaGRTaEluSGxPRkFSYXFjbFlLRTk0Sks0TTZE?=
 =?utf-8?B?bS9tTFU0NXVBcnFkaUhuYkU4Y25UNUg5dmRnZGZ2dHBOUGdOWWp6bHcyZk1E?=
 =?utf-8?B?RlB6TmFVVGhBNmU4RmZyblZwTERwbWpLa0htWnpwM2w0WEJrdmsySVVaVEdp?=
 =?utf-8?B?SklUUloxTHhKYUJtUk5YSElqMXE4QWhNMVVqOUlqd29rV0ZvcnZiTzFhNkVn?=
 =?utf-8?B?ZHVZM1BsYWM3ek1wS3hzeUt4TkNSUWUxaytDYXllUngwTGpzSFlETWIxUktE?=
 =?utf-8?B?SnBCTWxwNGJ3NzhPekRCaTVpWmxId1hwZm5QTVlnV2tFMUhXazh4bTlRQ0JV?=
 =?utf-8?B?Uys3MDBiYjlvRVhTb3FJcml6NGRvREl2RlpyeVZCSmxEK2JDU1JaMUVlMWFC?=
 =?utf-8?B?aFJtanl3dk5MUm8vTG9RSHRRUmR0czFsYlVFOWhnWkFJWjJwZmQyYnlHMmhO?=
 =?utf-8?B?TFZqVnZPdjJIMzdNdCtSUEF2R3hkb3ZKN0lXUlJGcWVMdzNJR2dqRlFxbktB?=
 =?utf-8?B?TEw0NEFGdStKZ3lBcjhzcWdBV1V5OVRFWE5uQ3NIUTFmNmI5RXRBR0MwbU1T?=
 =?utf-8?B?d2tQMW11RmlZQ20xREtxeSs2Nktvd2ZNMnMxVklXM2puMlplVExDcGZCQVRy?=
 =?utf-8?B?QUtvTlZXRlNxUXA0bVpqU3ptK3VRQTA5NUdFWUsyWnJrYXVtQ1lIcHJaTU1L?=
 =?utf-8?B?SnJHRzh2MGhiekNxNXRadWtqdkpvM21mWE80ZjNDV1JjdUJVd1c4RXVNZW4w?=
 =?utf-8?B?UEl5c214V2FUWE0ySWJwS0N6cmlyY0RqTFhXYmZzcml2TUxZY0Fhbnp2WEtP?=
 =?utf-8?B?dHFDQmlnR2VocUVSYUlGaS9vMklKak5OWVgzd2p1OGhlYitHTVNWekpoNFBQ?=
 =?utf-8?B?ZlpLdkZpMytEOGJpRTVUNVVocnlKNHljZFVHR2VHTE1tQ0NMV0gxTFhFcUJI?=
 =?utf-8?B?MkxSUmJpVlRDTDkvNEV5aXhhY256ZExhYVlBWWxiMkhkOVRBZFE2Qk5GeFZK?=
 =?utf-8?B?NEoyKzFFQTNlY3VNNGFqeW1vancwRnJpRmpVODdhZmZuWEpFRExmN0ZDajNs?=
 =?utf-8?B?ZDB2cVhhelk2eUFCWmJvQ3VnTHdtNlIrVTRTZE9IM1ZoU1d1K0pHUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 566a98f2-c688-44c8-c84d-08df515c6a89
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:42:27.7282 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /m4MFPCSOWZ3KvHBbjyTiH3x5d2NLR9K5O3gpKJH3yEgB1tcfWk/1jmE2n2OhN8o9nezEm+MQfTGdDId2ZmPGA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6750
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-19 22:19, Changyul Lee wrote:
> criu_get_process_object_info() holds p->mutex while counting events
> in p->event_idr. Event creation and destruction use p->event_mutex,
> so the event IDR can change during the walk. If an event is removed,
> the walk can access a freed IDR node.
>
> Hold p->event_mutex while counting events.
> kfd_criu_checkpoint_events() uses the same lock when walking the
> event IDR. Event creation and destruction do not acquire p->mutex,
> so taking p->event_mutex while holding p->mutex preserves the lock
> order.
>
> Fixes: 40e8a766a761 ("drm/amdkfd: CRIU checkpoint and restore events")
> Signed-off-by: Changyul Lee <lcy8047@gmail.com>

Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>

I applied the patch to amd-staging-drm-next.

Thanks,
   Felix


> ---
> Found with a static analysis tool we are developing.
>
> Compile-tested only, with x86_64_defconfig plus DRM_AMDGPU, HSA_AMD
> and W=1.
>
>   drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 2 ++
>   1 file changed, 2 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> index 3d2136adb62b..20e3bbd073a5 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> @@ -2234,7 +2234,9 @@ static int criu_get_process_object_info(struct kfd_process *p,
>          if (ret)
>                  return ret;
>
> +       mutex_lock(&p->event_mutex);
>          num_events = kfd_get_num_events(p);
> +       mutex_unlock(&p->event_mutex);
>
>          svm_range_get_info(p, &num_svm_ranges, &svm_priv_data_size);
>
>
> base-commit: 8dd68a79583aaf6df6fe4feea3ee9e9f26b02993
> --
> 2.43.0

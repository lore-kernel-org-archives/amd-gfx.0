Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD84606A32E
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VwhFRllj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DBD74113526;
	Fri, 18 Dec 2026 09:58:47 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011019.outbound.protection.outlook.com
 [40.93.194.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C67011354F
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 09:58:41 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rI3zY2llxT1l8xEIQsyYaE5f6ddthQTo/Jd+kB7/8eeVRXnBepLp3FDozmVGjnDWeX5NTv08iJ39LJNuYz6pa/6JVF87tpdIbY2oqiXy0rY1aD28yYSCl79rNs0Sjp1Je5goHP7cn2sQbc2z4zLV/ofLu8/AxoJmgFaCt2aWkT8U9rPMA8DmQzMLQB8UyBJOhpSA6m1HqqyEgAeBE+8Kj0WdOQ8AsZo/EiQXr4aCgGVner9PsrisFEP0cJtOtqB20x5zMmlzJEe3y1umjvsGF5i8qhvjTM1Wh0b109O0qKM/VNdt2QfkSi+wYHnXvw/WO749QR4Uvvk4RUwS10NGkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PLqmGSaKcpGo6G/EK2b/j6/Wob8kemYkV3OxqKvhR/I=;
 b=jw8rFvHO3ooRgM79PXFm6MpEY/ppHVgKIEQVWCqy8ZR/wjqIfo6peGA09Yc76swBDmXltCeED5XBYlsQ/rwWG7Rp0Y8oD2LIAE0GRJ81I79TCq65ti1vAeEO9SDN0kH5r5ky0GFj/PLvMlZ0g2a1NV6j+Dk/fYU0+OIqel1mtOJe08iw8HPqjLyp6jlF/n6wXGzF3QhcrnD7hvMp/RkdrEN0cNJ9YsFUTbQlsUhjXuyDu5DZTpl/YDT92nEXyk44u5IF6rWnZrXKERAvV4OyenIwolj2X1+NvTZ9sJh3c8R0/wX6LpXJi1pNgyhHkiPhSoXUDw1EobxAinlxWpQowg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PLqmGSaKcpGo6G/EK2b/j6/Wob8kemYkV3OxqKvhR/I=;
 b=VwhFRllj5q4n7OGmiMj8euk0pp7gSL7lENYuyzlYYXtPZpgiV4orGeVY8prfTxMDzVIDdQg40636zLlLXe7k9vZl0T+7hpkAhRVObGh6zNu8rB3M22eFsxnh3pXEeTLGNAonkH6MmvHB1c+/M5+YPOEBqeY1n7V+CJX3xYq351g=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SA1PR12MB7412.namprd12.prod.outlook.com (2603:10b6:806:2b2::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 09:58:38 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 09:58:38 +0000
Message-ID: <2f318d9e-8e7d-4bfd-8acb-dfa6cd21b472@amd.com>
Date: Fri, 18 Dec 2026 10:58:33 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 01/10] drm/amdgpu: skip unused entities in
 amdgpu_ctx_fini()
To: Ruijing Dong <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, leo.liu@amd.com, Boyuan.Zhang@amd.com,
 David.Wu3@amd.com, benjamin.cheng@amd.com, yinjie.yao@amd.com,
 Pratik.Vishwakarma@amd.com
References: <20261218012158.2695472-1-ruijing.dong@amd.com>
 <20261218012158.2695472-2-ruijing.dong@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261218012158.2695472-2-ruijing.dong@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0258.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e8::12) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SA1PR12MB7412:EE_
X-MS-Office365-Filtering-Correlation-Id: 736b7d43-df7a-44fc-faef-08df5ced7cb2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|261009223027099003|261021121427099003|22082099003|18002099003|260925021311599003|260925021911599003|261102123227099003|56012099006|260925022911599003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: wObjOwAz1RBVPxkw3AHFCtUT/aThyxxbb6ZvvGOr6i0CGAtB3SjM8F2XCLBqzwiJHhMSqhrPU/4ViATKsjr+nnGeFVSN4qOG7YDiLTF3CwcZYvNxlmJTyhYMRzfQMScs6Dn/BYAAalf6pFO1cUxcVgutz7cmHQMw6LMJBeP1oKzNLMLSGyCQZ3kzp7Ti1iXdDciG+YP3a1gVIINga06J2/A0as/Y8X5xP7wlYuhawqFG+FElF0V2uXKW/87TGXjP6W2lvfWh0rS33k71acYETOud4iYeuFeGpNWogv7elTNx/jr/suM29XeDQauM897CNyJ6EvW0tfY2SKyu+zyZVd6u4vO8wSttVY595YolpztwjnWXYS79MrnoZrlh5W/Gem8NWcdfg2+R12i7g8siReTY2tJmKQCUPwnUn5zXgQAV2YDmKxZzPBmrVB0tUy8pLdTfsTpcKJBJeLM+BBJF8dbmWyxROVO/7lknJB1tiRx/nEcLYi3QiHxmgyJd44W56QhZfqHn9+jxLE9hYDFH8sWTXCfgxdrJJYyn1Fdgam2cyUbLKK/rMKY8TMkbsTt9eVMxAZ4akP/D7ilPpivHIgiizSovuVvPHPGUoeI66BS9yjg9QWw0Yfv7tnVdDTn0iYquP3YsMMiDCZX8K54IkYnrIP7pfLbTV36veLuoiKY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(260925021311599003)(260925021911599003)(261102123227099003)(56012099006)(260925022911599003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q3crR3UvcTA3UVdLbjlJYlJMT1hidldTZU1FUk0xcUtPUmoyeXdKb29QeHh4?=
 =?utf-8?B?UmN6aExCNmIwMzJBQlJBb08wMjladjY3YkN4RGZDZGk3eTJNMnZWSVlUQlRM?=
 =?utf-8?B?SHkrbzNyQXd0OWwrVzVWL2I4b2FGd29xVVlvTmhLc0Q1Z2l3M0ovS3BvWUgz?=
 =?utf-8?B?YXY3djRWUWtJR21yUmM0TVdnNml2S3c0U0tHdHVhbllaMEJDZHFFc09ZL2Ny?=
 =?utf-8?B?c1ZKK0tNOEZuWHNrWE9nd2M2Q1NmKzU5T243MGl5dFd5VGw1K2hWTTJ3aUJx?=
 =?utf-8?B?ZStuTmxJRlR4eXVjRURoM0Y2OFJmTzZDbExST1B6MUU5YitKZnhuVzdDenpD?=
 =?utf-8?B?WSs1NUVtQlVTVTc2cUIxWUwvMThnSnRmUG84NjVLaHZwQlhzVHFXc3diTHpP?=
 =?utf-8?B?eThpUldQbEZTSHBGV1IxUmg2ZmlrenNvb3Vlc2N2ZjVsMkwzUmVyUXB4K3NC?=
 =?utf-8?B?MElib25TYjIvQjA0SFYyenNDRWEvMzNodnpTM3pQZDVkTjBvNU01cmhMNWxZ?=
 =?utf-8?B?NjR4YUhEVjVjV3ZUSWtRUkVaNmltQjJFc2xMTHdDaTVPSXhZWXFSbk14RmdF?=
 =?utf-8?B?bUdHN0pWUVF3cDJpYjhQUzI0djFSajZnSmJFMGZtY0NxaFBLbzNscDloa1lX?=
 =?utf-8?B?OVJQazlZN2xQaFpyNWowTXlsVk1VeVFQSFc4eXg4amFQOVd1b2M4VEtPMkV3?=
 =?utf-8?B?Y1M5eUhSN0lrQzB0eXBHQmwyTjMxcmFPVU8yRVVsOUJvRnZtS1h4NnVDbFYr?=
 =?utf-8?B?WE5zeUVRZkhCelhIZFlCa2EwalM3ejVyc2RFMDlLTDBCamRPZlJLRE5WcUNa?=
 =?utf-8?B?UHA1VE50RXV4VHdyYmFkNUtYVVVVUFJ2bENUQmx2VTJsb2dkRjNjWkczODJs?=
 =?utf-8?B?cWkwVU9tbURXM1NuMEZ0VUJJbDZEc3BlU0lMRlhLeDF2bzRuUk9UdDJPTXhi?=
 =?utf-8?B?U0swaUFleHhmcFZqcW0xVHZIYjBYQjY0TEZJcitaY1R1bW5JUDN5TXNWQk5E?=
 =?utf-8?B?TTIyRk44TVZsYkdYdG1CelFaSlVaMDg3SklldVVCQlZkQUdoQWpLeGJRdXVt?=
 =?utf-8?B?UHYwVjdUa3JTVUZXZkhHb3ZkbTRGZEkwamJWS2VJTXB2d1p1RVRKZEJuYndv?=
 =?utf-8?B?d3RqbUMwTThNcGYwWmZUSEhhc3JHT3V2Znh1MndxeWZOWS9NLyt4R25LcWlE?=
 =?utf-8?B?cFNnaEZrUTlvYnErcmJYamtBRzIwU0JneTNxdUlsZUhzdzU4QWFIQTN4Ky9w?=
 =?utf-8?B?UmtBVjJvY3pvSkJWa0dBNlE0TkZMVE9iZ1RGV2p4czk2QnowM25DUVpmZ1Y3?=
 =?utf-8?B?ZWlka1R5b3cyTXJ2KzUrTmtOYVhrWStnTUhTejg2RWQzYVBpWkFXMXNxdURp?=
 =?utf-8?B?V0ZrV0tuQ29SYklzOU1laUNJZzFZenpHaWdLRjJld0JxVjNaMDB4TlZZRzRt?=
 =?utf-8?B?WmNnWEZsN0ZTbTJMUTBQSVNGSXhUdmpOaWs5UTFSR3RIZk5TQnZoQkIxNFYw?=
 =?utf-8?B?cnN4NzRxQ1M0SDA4bGVSR283TG1vSUNhQWVPTGRVNTY4OExoYTVrdVlJdkQ5?=
 =?utf-8?B?YnR4THE1VUVtUlJEMHZScnp1azFTb2FCZ2JXWlVmL3pFS2czOTE5SGJTYSt5?=
 =?utf-8?B?WGF2ZnRDN1AxQWJJMy9wclVkRTcvS0ZJeCtDU2NuZGR1RUNPZWRwdnhueEhG?=
 =?utf-8?B?WERaR2JqRTljUmpEeThMTEtTZEhyRWxuTngvek9UaGxTbjd0RGpnMVNJVFp3?=
 =?utf-8?B?NGpwTC9oamZiUjJkaHF3ZGNaZVZEUWVjSEQ2a2Fra2Z3djRjeis5SDd1YkJH?=
 =?utf-8?B?aDh1Ukk5OFZOeHZETjQzYSt3VG0zdkNrYWozbDFOcmFNSkVZZVdMdGd4YmY1?=
 =?utf-8?B?VHVkZ3hHWjFINGxyOUZpUWhTakVwd1lqc1YrVFNuQVZZdjYvamp0bFRlSjI3?=
 =?utf-8?B?c1VJaU0wWGVpMmR1dVJ1YUVyTnJpZml3NzhBell2YXFlVVdzRVZ5Z3VmU1Qw?=
 =?utf-8?B?YVladFgyWHcyeTE0cXowMUNJVHhqdjd1QnoyMncxRmRrTXdIVndWOVVsVGhP?=
 =?utf-8?B?WnowSktWMU1xY3ROUlM4THBlMXF2YUNMVnIzVTdhQ3FST0hXek13RktLNTlx?=
 =?utf-8?B?enpiWTZBNzR2ZktqL0V6WnNMQjI5ZDBZQWQvcGs4eWx4bzFOdzMrcTVmaDhr?=
 =?utf-8?B?Y1JRNGJUZDkwV0V2ZTdRczZ3Nmxhc0N5Vm4rbXBMa1pwMnBoWWt2SStPblU2?=
 =?utf-8?B?cjdRWUZGNjFmV25YaGpwSTlkWDcyYjVBZzNDbjZpWDNEMWFkSjlRNlhYYTdO?=
 =?utf-8?Q?h2MrX6H7Tm7qkpwCE6?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 736b7d43-df7a-44fc-faef-08df5ced7cb2
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:58:38.0557 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +75vms8Swfx9ksSXoGXyc8YlzhXnLiHw0kCeba8fx1QWtsI3Ehb8X8RAJoqNXN5k
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7412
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 02:21, Ruijing Dong wrote:
> A context creates its entities on first use, so most of the
> AMDGPU_HW_IP_NUM * AMDGPU_MAX_ENTITY_NUM slots are empty. Do not add
> their zero time to the manager: each add is an atomic operation.
> 
> Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>

Ok that is the second time I see that clear NAK now.

The atomic64_add() has less overhead than skipping empty entities.

Regards,
Christian.

> ---
> v13:
> - new patch: the NVE HW IP types add empty entity slots to every
>   context
> 
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> index 2f0349233695..d0d839b38578 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> @@ -421,6 +421,9 @@ void amdgpu_ctx_fini(struct kref *ref)
>  		for (j = 0; j < AMDGPU_MAX_ENTITY_NUM; ++j) {
>  			ktime_t spend;
>  
> +			if (!ctx->entities[i][j])
> +				continue;
> +
>  			spend = amdgpu_ctx_fini_entity(adev, ctx->entities[i][j]);
>  			atomic64_add(ktime_to_ns(spend), &mgr->time_spend[i]);
>  		}


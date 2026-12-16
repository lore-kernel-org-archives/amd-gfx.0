Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2461606A322
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 14:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hO9SOznY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8FEA010E346;
	Wed, 16 Dec 2026 14:55:11 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010035.outbound.protection.outlook.com [52.101.85.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDD7210E171
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 14:55:04 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YIUctmIv0/pLZuppnnYBfV8p7fZa/CORpzq2hS2ZNYXF6pURETnSYo6MAzzlS7wxjMgAh4MjhyFbiUaN6P8xYlUDdQaZcIj5Yp/zxXrLH1vENS/4ehgsz5rSggcW2ql8WS35cf0Awp/vgLVDt2cLxotN7Snx6HlSFPCIOMeKN1M22HOwf9mcr6Kyo6uA9kyDI9caaymxrU8fHttymcwbb3PVZax7Myh7FZpzONibVHqjOD8z+FjzqelX/u13dtwLD9cRh4+TAr/YQ7a0Co/3YifJWvoYvfNFh8qRIiucAZm3hjwj72CINqf+BgCfmdDS+eGhmGoekkaS91VJ/dGZ9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XqoYwmEoS8/drD0cXV6CL+HVj1BS4yr3n+8lMEyw12A=;
 b=k+0dqayOYy02wXvjRcmZwmBls200apKB0Q0IRZ5P2ypIxLm6jfK87mUsXzzNJ5zndmYrmgJxkf8TUt/PGvz4KrEAi/y0o99EZPYPImFkHtklR9mMv4+khKqKRDIeyMdXDPdDWhfhuRXvoSsRfeHjTuumnzxGGlGoOJC72AElyljWKvsiXym0hNvXv8DKzcmT07IdSOwf0c3/KCzMKPFyP5TWBo0yob6TxWUX6fan4sh7t/2UimP9bIBDzb0MA5EmDAZdkqYNZ154Iv78eSWuN/5X9jinvYFRO3qjhtjywYF7+xGetXXOAYBXjmlsz9Z7lrmH/s9wg/KSSIX22rGR1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XqoYwmEoS8/drD0cXV6CL+HVj1BS4yr3n+8lMEyw12A=;
 b=hO9SOznYqQunP7cyaomD54LdVXMxk/JnOvC4R4FviAAcEX9Q+yj8d6VPK4rH/zN6wV2Qe8OgH4SeBpt6msOeuZ3XVpTN/cRRs70ASZAyoVZ9IMZzJbpcoDZOMFDMODD0a+la2X5jz0hoVSz8j4ZAGzbCFehYhkgWRO41EKR5R74=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB8558.namprd12.prod.outlook.com (2603:10b6:8:187::22)
 by SA3PR12MB7859.namprd12.prod.outlook.com (2603:10b6:806:305::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 14:55:01 +0000
Received: from DM4PR12MB8558.namprd12.prod.outlook.com
 ([fe80::1b2b:b6fc:16eb:2422]) by DM4PR12MB8558.namprd12.prod.outlook.com
 ([fe80::1b2b:b6fc:16eb:2422%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 14:55:00 +0000
Message-ID: <9d2fe414-a196-42f6-b872-60a1eaa6d775@amd.com>
Date: Wed, 16 Dec 2026 09:54:58 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdkfd: take a process reference for the duration
 of an ioctl or mmap
To: James Zhu <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com, Felix.kuehling@amd.com,
 christian.koenig@amd.com, philip.yang@amd.com, Harish.Kasiviswanathan@amd.com
References: <20261214135633.964946-1-James.Zhu@amd.com>
Content-Language: en-US
From: James Zhu <jamesz@amd.com>
Organization: AMD RTG
In-Reply-To: <20261214135633.964946-1-James.Zhu@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0101.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d7::17) To DM4PR12MB8558.namprd12.prod.outlook.com
 (2603:10b6:8:187::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB8558:EE_|SA3PR12MB7859:EE_
X-MS-Office365-Filtering-Correlation-Id: ed5860c0-7a43-4192-6354-08df5b848ed1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|22082099003|18002099003|10067099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: VK08lTPb4/R5IYnf9k870OHB1/tzDaSttRzH77e1I90/lvHBooqa1pfUK0s9BCLYWSzpAkAqi8v7Ylawc2uhVmF4MDRzfm1WwPNP8JGjZ57NdkARs0nHLqz2Uq1kxILCiTmOzKex9a8nn02yX2ytnKAhU/oH+K7aw8434Wq7TUZAt1D/lVbkXl65ow2b83xMMBWEQihVJnV2DSysVL1ZmE89BF0fI3piywf8APxVJoptrIC8KaxW+mrXh/QuuzT/xd1qwUtxHtGzT3t27xSRCBoDPrf9+eXy9ldAIu48DnoEpN3ht9FMI+OHUfS1rP0PZnZCq4EJ9mETWkSgTVFbQOC1QF+JMRH/3O/awIosJeYLgsz/NEVoZ6qUTAQg8vIVzSO/aMB9RWZZNyrBYYVoRVfb4hsUBoMTj5XkEe2HGtv9oKHfEcGL/ZZeZPv+frzcapvWNb1rbsYfrjaH7N6i9W4ak69EKRcp6t7BSS3zt1prgXv6RICztfg2hjK/uz1CUdSnDDBl7+bA4DLkUbPedyqTXhsQaDQDE3wEME+LEK40ZJ+GY4ltV1/urseFjbVS4SDR/QS9qycfNrR8IwS/+DR0gfo6uGoHj/ffRW5HPdvphsb53vRf71gOsVt73YBUrVa/1xP+ltz+3f917NTkDxsfa0nBlBgLdnlOvgxL3bk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB8558.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261009223027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eGVjd1FQZnNycVZ5VGtLYm9pTFR1NGFGaFN4a2ZsRXFGNGdXQ3hUYVIraEVL?=
 =?utf-8?B?NEVzWEdZTFp2Rmk4YmRUb3hJeVF2YnZCVVJiKzBYL2tqa3c5S1YyUzhSMTBp?=
 =?utf-8?B?QksrMmN5NjRnVTdVU2RSOHZqN0c3WStJYjdSK0FlL2M5azBaZlhHZzFqbE40?=
 =?utf-8?B?eXJqazNrd3Z4dUJ6TnlwZFJwK3BoZGcxbTc4ZTI5TTMwcWI0SWVnNXZwTEE4?=
 =?utf-8?B?QWZLY09jUS9QOG5FU1ROU1ltZ1dxa0xNSEtGalJkTndQcHV6L2pkcVVIM2JO?=
 =?utf-8?B?TjQyOXdrWGp2bUNFUnNyaGREajFXZ25RcFVIenBCelpHdkNtQ1VLYU1ZUDdX?=
 =?utf-8?B?ZXlrWGtCT3FmR0VWTGFEdFlaUXVBd0xSZzZ1NUNIREhHT3FGdmNQUmJYMTY0?=
 =?utf-8?B?dmVMVVJxenNsaU9nNmE2Lys2YncvN3N1eno5L2I4eXFTZ2VWNFJLQ0UrOHl3?=
 =?utf-8?B?RzZRSFg4NWVBYlVHMHh1cVlsT283dnNtNkM3bVhqYmtYTFNMN0J0QlBmZWZl?=
 =?utf-8?B?cmc2Y2tESEQzVXV1YnZBWUhOMlgwSUdmNWg4VUhzdEM0VWFVQ0xIVXdrWloz?=
 =?utf-8?B?RG85TE9VRytRRXdwS2JwZmxNWWVCTkpxTFBpVktGZEpTSzZ5VVhpa2VVeEt0?=
 =?utf-8?B?dytsTVRrU3orYjJrSkVITXlsdXgyY2M3alA5Rk01WUVleEZUOWFkNzM5NVp2?=
 =?utf-8?B?VXZ2Mm1KdTBrNkNRSkNQWU5CRUdRR3lIZGpVbld4NktpWU1pbXkrSHVTejZ0?=
 =?utf-8?B?M2VJQ0VoNnUwMjA1alN5NHQzeCtBcktpcFRzaWlNZy9PYTdzeVd3bW5Ra2d3?=
 =?utf-8?B?SlUwVFEvaEZERldHU0VFRUN0V1BMRkIyL3ZzVndKdlR3VlloUUs3SnZzdjJp?=
 =?utf-8?B?cWd1MW1WWGhNM3k5OEVaNnV5SE9kUUdJeWJvYm5aelBuS0NKcm1OOEROQ2dl?=
 =?utf-8?B?Q1l6NDB6YmFiUWJPYUlLU3diVU5TY3RVMzZIZXBuL0hCWkZ0K0p6UzRWNlc3?=
 =?utf-8?B?Z1JnYk1yL1ZyT25sUk5VWEhWTXJ4M2NCcmZaOTFBUXNLdnFXamhiMEFmWUpJ?=
 =?utf-8?B?Y3NTeGl3eGZXMjRkWXY1T2VjZ2hYdlQrNi9rbWtjcFpsWFVJaHhkeWJUK1Va?=
 =?utf-8?B?WGtzYmZ2eW1Rem9sWWE5YUE4ZER4Y3NHb3NZM2RXYU5nNTZURnFoRHpxVnNG?=
 =?utf-8?B?WEtqditBK01jQTd0dU5lK2pXWFduak5yWUNwOGV4MTJTUU9iazl6WUVIMHdq?=
 =?utf-8?B?aVZCcGRHVlpNc3huQmUvQjJ6aWw2bDA0a3lodnlDNnNSVVdKSlZzYytjSWZl?=
 =?utf-8?B?VmNiMDVKNFdVeGpoU0RZVHZ0VTBrR2VyeU5HUFNaOWNtTk14cFJsVWlDT2Vi?=
 =?utf-8?B?V25OSXdhcysxS0V1cExmU2U2L1ErMnpPREhLRFAxRVVIK3U5aW5Hc0pJNHNZ?=
 =?utf-8?B?Q3FkRW1tTnl1MnM5S3c2b3ZvVVlNNDlteUlIZkluRDFLa2k1YXdmSUdPbDVG?=
 =?utf-8?B?RS9scE9uUU1tVkJsOTlSc1E0YzZoZjFRK0lLc2kzZGxHRVBvbWt4eU1OR2Vx?=
 =?utf-8?B?amh6NkxWK09kU2xpN1lXYkRjTDRhZ1I2aHZYaTVua002dnpyVGhVaEMxM2w4?=
 =?utf-8?B?WDIyc3ZBQ2dsM1ZrMk5RUjgrUHo0clBYV0VJUURKWXB2dnN0T2M2ekFDcTJp?=
 =?utf-8?B?Z2tmSmlPNEw3eUE5RGE2UzVmSmFpWFc3b2IxQ0wxb1V2M3RGNEp3VGFYcEJH?=
 =?utf-8?B?dGJuRjlhWWFVQm9VMHJ6djhEZlVaU1JPR2oveWFSQitSc2hoODAwblc1WHhX?=
 =?utf-8?B?Y3FwMUdpMUxnck1OQ3Q0U3YxVld0ZXdYWkdSVndrRU8reGdpeS9OVVh4djZB?=
 =?utf-8?B?UHZub0pFNzJrSXFuOXo5b2QyWjAyUDUyeEhadEhSZjJ0b2p3NVo1bENKeEEy?=
 =?utf-8?B?Vi9ZWU5Zc1RmTklWNnRSWlNpWFpSR2ZLVzA2UDNLVWZYbmRUYmprYjRGNVJm?=
 =?utf-8?B?SitsYWc2RGR5OXRha1JFNWNMV3FwakFJTldBSGEyQ1dJSlVxOU9mLzR4aEs0?=
 =?utf-8?B?c2xGOFVnMHFBTjc3cW5VYkNpaFBDMXpuZStFV1JRQ2hrQVFOakUwWjZNRVpw?=
 =?utf-8?B?YjY5MjdTYjMxRFdzdm9nZWlUcWszZ0FmdktNOCtXWDcvdzBuQ1M1UWpqMFlK?=
 =?utf-8?B?YWw5WEQwYkVodUpsbzJXSzR0emdWbTQyeFBpNXRjTFZHNUVZdXdtWWttSnVv?=
 =?utf-8?B?ekkyUEVoU0x2WGM5RkRtcFIwTUJKU2s2WEhlSGEwWC9kcXByZ1lhMzZjT3V5?=
 =?utf-8?Q?8om3bt8TL5cFK5LjIV?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed5860c0-7a43-4192-6354-08df5b848ed1
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB8558.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:55:00.4370 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: noAcPq3dlYQm/uKBHrU9y5izDD8jNesABqx8tQ7XkpSDctAcAeERzgmHieoLjc9V
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7859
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ping

On 2026-12-14 08:56, James Zhu wrote:
> kfd_ioctl() and kfd_mmap() use the kfd_process stored in
> filep->private_data without taking a reference of their own. They rely
> on the reference that the file holds.
>
> AMDKFD_IOC_CREATE_PROCESS replaces filep->private_data with a new
> kfd_process and drops the reference of the file on the replaced one. A
> thread that read the old pointer before the replacement can be left
> with a kfd_process that has been freed.
>
> Take a reference on the kfd_process in kfd_ioctl() and kfd_mmap() and
> hold it until they are done with it. The kfd_process read from
> filep->private_data can lose its last reference before the caller got
> its own, so read the pointer and test the reference counter under
> rcu_read_lock(): kfd_process_wq_release() already waits for an RCU
> grace period before it frees the structure. A reference counter that
> dropped to zero means that the pointer has been replaced, so read it
> again.
>
> kfd_ioctl_create_process() read filep->private_data outside of
> kfd_processes_mutex to check it for NULL. It is never NULL for an open
> file, and the read would race with the store of another thread now.
> Drop it, the check under the mutex is the one that matters.
>
> Fixes: cc6b66d661fd ("amdkfd: introduce new ioctl AMDKFD_IOC_CREATE_PROCESS")
> Signed-off-by: James Zhu <James.Zhu@amd.com>
> ---
> v2:
> - Trim the commit message.
> - Drop the second patch, it is not needed after commit 235add45a049.
>
>   drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 72 ++++++++++++++++++++----
>   drivers/gpu/drm/amd/amdkfd/kfd_process.c |  5 ++
>   2 files changed, 66 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> index e1c79277e57b..734621d19594 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> @@ -223,6 +223,34 @@ static int kfd_open(struct inode *inode, struct file *filep)
>   	return 0;
>   }
>   
> +/*
> + * Get the kfd_process of an open file, with a reference on it that the
> + * caller has to drop with kfd_unref_process().
> + *
> + * The reference of the file is not enough to use the kfd_process:
> + * AMDKFD_IOC_CREATE_PROCESS replaces filep->private_data and drops the
> + * reference of the file on the replaced kfd_process, while other threads
> + * can be in an ioctl or mmap on the same file.
> + *
> + * The replaced kfd_process can lose its last reference right after the
> + * pointer was read here. kfd_process_wq_release() waits for an RCU grace
> + * period before it frees the structure, so the reference counter can be
> + * tested under rcu_read_lock(). When it already dropped to zero,
> + * filep->private_data has been replaced: read it again.
> + */
> +static struct kfd_process *kfd_file_get_process(struct file *filep)
> +{
> +	struct kfd_process *process;
> +
> +	rcu_read_lock();
> +	do {
> +		process = READ_ONCE(filep->private_data);
> +	} while (process && !kref_get_unless_zero(&process->ref));
> +	rcu_read_unlock();
> +
> +	return process;
> +}
> +
>   static int kfd_release(struct inode *inode, struct file *filep)
>   {
>   	struct kfd_process *process = filep->private_data;
> @@ -3351,7 +3379,7 @@ static int kfd_ioctl_create_process(struct file *filep, struct kfd_process *p, v
>   	struct kfd_process *process;
>   	int ret;
>   
> -	if (!filep->private_data || !p)
> +	if (!p)
>   		return -EINVAL;
>   
>   	/* Each FD owns only one kfd_process */
> @@ -3370,7 +3398,8 @@ static int kfd_ioctl_create_process(struct file *filep, struct kfd_process *p, v
>   		return PTR_ERR(process);
>   	}
>   
> -	filep->private_data = process;
> +	/* Pairs with READ_ONCE() in kfd_file_get_process() */
> +	smp_store_release(&filep->private_data, process);
>   	ret = kfd_debugfs_add_process(process);
>   	if (ret)
>   		pr_warn("Failed to create debugfs entry for the kfd_process, ret = %d\n",
> @@ -3383,7 +3412,9 @@ static int kfd_ioctl_create_process(struct file *filep, struct kfd_process *p, v
>   		pr_warn("Failed to create sysfs entry for the kfd_process");
>   
>   	/* Each open() increases kref of the primary kfd_process,
> -	 * so we need to reduce it here when we create a new secondary process replacing it
> +	 * so we need to reduce it here when we create a new secondary process replacing it.
> +	 * Threads that are in an ioctl or mmap on this file hold a reference of their own,
> +	 * see kfd_file_get_process().
>   	 */
>   	kfd_unref_process(p);
>   
> @@ -3692,7 +3723,7 @@ static const struct amdkfd_ioctl_desc amdkfd_ioctls[] = {
>   
>   static long kfd_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
>   {
> -	struct kfd_process *process;
> +	struct kfd_process *process = NULL;
>   	amdkfd_ioctl_t *func;
>   	const struct amdkfd_ioctl_desc *ioctl = NULL;
>   	unsigned int nr = _IOC_NR(cmd);
> @@ -3729,7 +3760,11 @@ static long kfd_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
>   	 * that opened /dev/kfd can use the file descriptor. Child
>   	 * processes need to create their own KFD device context.
>   	 */
> -	process = filep->private_data;
> +	process = kfd_file_get_process(filep);
> +	if (!process) {
> +		retcode = -ESRCH;
> +		goto err_i1;
> +	}
>   
>   	rcu_read_lock();
>   	if ((ioctl->flags & KFD_IOC_FLAG_CHECKPOINT_RESTORE) &&
> @@ -3816,6 +3851,9 @@ static long kfd_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
>   	if (kdata != stack_kdata)
>   		kfree(kdata);
>   
> +	if (process)
> +		kfd_unref_process(process);
> +
>   	if (retcode)
>   		dev_dbg(kfd_device, "ioctl cmd (#0x%x), arg 0x%lx, ret = %d\n",
>   				nr, arg, retcode);
> @@ -3856,18 +3894,14 @@ static int kfd_mmio_mmap(struct kfd_node *dev, struct kfd_process *process,
>   				vma->vm_page_prot);
>   }
>   
> -static int kfd_mmap(struct file *filep, struct vm_area_struct *vma)
> +static int kfd_process_mmap(struct kfd_process *process,
> +			    struct vm_area_struct *vma)
>   {
> -	struct kfd_process *process;
>   	struct kfd_process_device *pdd;
>   	struct kfd_node *dev = NULL;
>   	unsigned long mmap_offset;
>   	unsigned int gpu_id;
>   
> -	process = filep->private_data;
> -	if (!process)
> -		return -ESRCH;
> -
>   	/* Same check as kfd_ioctl(): refuse a fd inherited across execve() */
>   	if (process->lead_thread != current->group_leader ||
>   	    process->mm != current->mm)
> @@ -3901,3 +3935,19 @@ static int kfd_mmap(struct file *filep, struct vm_area_struct *vma)
>   
>   	return -EFAULT;
>   }
> +
> +static int kfd_mmap(struct file *filep, struct vm_area_struct *vma)
> +{
> +	struct kfd_process *process;
> +	int ret;
> +
> +	process = kfd_file_get_process(filep);
> +	if (!process)
> +		return -ESRCH;
> +
> +	ret = kfd_process_mmap(process, vma);
> +
> +	kfd_unref_process(process);
> +
> +	return ret;
> +}
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> index 7fc09674a3bd..6bf9d93ab512 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
> @@ -1380,6 +1380,11 @@ static void kfd_process_wq_release(struct work_struct *work)
>   	/* Signal the eviction fence after user mode queues are
>   	 * destroyed. This allows any BOs to be freed without
>   	 * triggering pointless evictions or waiting for fences.
> +	 *
> +	 * The grace period is also what lets kfd_file_get_process() test the
> +	 * reference counter of a kfd_process that was replaced on its file:
> +	 * it must start after the last kfd_unref_process(), which queued this
> +	 * work, and end before the kfree() below.
>   	 */
>   	synchronize_rcu();
>   	ef = rcu_access_pointer(p->ef);

Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253D1606A324
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nSKCPQeE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABCF810E991;
	Wed, 16 Dec 2026 15:29:11 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010009.outbound.protection.outlook.com [52.101.56.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A5FD10E991
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:29:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MYWjFhybO9un1r1PQkhXJ2XmelIkIp+FzslzdS6zyoZBmrvvO1PKI0p70VPoKux2WwSeNjZnZV+8P1hqXczm4QfYAxBz+IzmT1+1KRTS818xfsr/yA9sCOgNMLZajIwbeUN+mkp3uwXTeMC6ptplb65LGREdLlbssG5Uc87XRoryEm4K4OuqNcXv9z9AFSmw5oVm59c7TXXCAD3j66uavCrwRueKyQYO2axkT3aL2441aGEucFS+NBttMdFZWDJYE1nl8ViF9MaIz+hrZVpnYAVrhBTNr+jGLRSLHW/toAuxsmh7YcixlvmXcubQMh2znw+NV97rlvcDOtuFnnAkVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Sr9miloffmk8BB2U7I/QWIN3FMTTp+TzPkXFlZ1t974=;
 b=WTVGijbgf+hoYpNTZW/hCIuAvz7FYy8mca2u0dkExPPMb9YaoOeh3P33l3h21Koab527/qQt+F/VGypY538bFnM9xWABJn4iv3u8JIxT1Z+77KL4ust7uJpDTljwv1DDjjLwcBpYZG9JTkWMwWt7vSPba9fgrTk7ze7iVZzUib3Mu8ZUmu3nPHXLUzb8B9ONgXYwOCUE9cNM0igAjDncfnVcmNaATLxVDqykA7Jm9AL9K8eDCAP0nhZNyft5N1OZSw3fVgboiw7DngN6BmZUyvJUDm7o7kxcQR2DRNEzHbftTjCYGx1UQVnpH9w67Rh8bT7SBia+WzEQwnHrK3DKHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Sr9miloffmk8BB2U7I/QWIN3FMTTp+TzPkXFlZ1t974=;
 b=nSKCPQeEcVG8D7LB2Vlm9J7LmCHyf3hjePloTq5DAtc63ekbizYXjZQXZZsh3mTjLFg/C2PJbyQkPyHnkpGmVM2fea5fdJB4MiUodRQ0eywgmuhDJsxk/FjI940O3kMxlWIc2Wruv7wfREG67UaENn030DMq9jkab6ooJ8uZAPc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by MW6PR12MB8836.namprd12.prod.outlook.com (2603:10b6:303:241::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 15:29:01 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0688.009; Wed, 16 Dec 2026
 15:29:00 +0000
Message-ID: <2df360f4-91f3-433c-90b9-6fbacba00efa@amd.com>
Date: Wed, 16 Dec 2026 10:28:56 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdkfd: take a process reference for the duration
 of an ioctl or mmap
To: James Zhu <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com, christian.koenig@amd.com, philip.yang@amd.com, 
 Harish.Kasiviswanathan@amd.com, jamesz@amd.com
References: <20261214135633.964946-1-James.Zhu@amd.com>
Content-Language: en-US
From: "Kuehling, Felix" <felix.kuehling@amd.com>
In-Reply-To: <20261214135633.964946-1-James.Zhu@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0181.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9f::17) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|MW6PR12MB8836:EE_
X-MS-Office365-Filtering-Correlation-Id: 87363f8e-bc88-44d2-776e-08df5b894f17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|11063799006|56012099006|6133799003|18002099003|261009223027099003|22082099003|261102123227099003|261026121527099003|261022075727099003|261022105027099003|261021121427099003|261028144727099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: BvorUsOI8nm9WdIF9PYcU/ccBxs6ua1M6b5wn5daVtHIBmWL3wZr9BejAwtT551Nz6u5UnDe02UWQx2OsmbXZWWE03Az3SYrhcYQcxEXR3c4sWJ8cjv0mAIpu+2k/icMSQ6CpeDdITjk3PXQ0WT+k7Nj9FwCll3SrxAWFfRxeTvMKVAbY0dGsYZRDCFcmmCbHu3z1P8OroEKoEQBnNPUCurjGCmHKcmRhpTqq2SYS064z7XTjl7F41u/Uky/fezWR3wIhWb/0MmSG2AkICBJyRXaNO9dEfsU/mhU7/ufH7wGUqTqba4pPxzmZtfhGapaJJ4y2ZQek347MVk5BXc5gfBRG6pHuNOHKw2HvpwZm73SU27HZ5guazZ90q5RL7zH3TbPLQEfPfd+fckCETdm09umoasZyoGyjUXuo53wVTO2qy0cugmTTLAdQ7XuVvCdgRS0cYaxXKV0JVbZsVJmheJD4bvUYoqiDQWy0zTu5lnAlgs0688/Sb8E3DC/fqgWA2U3r0F8mCujkSyxUjq9WM+86wGJXmlcvsR7ejgFaLjCyRl4y8YD5SVnnL8jOiAhtyBZY4/QfgltzG7I3s6c19dno+IAkK1vAcES4/qoIlUoroqrs/QPgw2R69TrdqiHJsUMVkhsbF89ebv8sEFdVP2TOesXdVglO9ho/y6RsV0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(11063799006)(56012099006)(6133799003)(18002099003)(261009223027099003)(22082099003)(261102123227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021121427099003)(261028144727099003)(261021123027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aVdySkpQMGFzdTltaTZ3bE80STVyOFNNQkl0OXNGMTd4UjJqN0xaN3BLQUN0?=
 =?utf-8?B?ODlvY1RBK2dLRkRtUGFoamh4SWVPT1BMK3E3TFRmdlhFcEM4NHZra25JaitF?=
 =?utf-8?B?OFF0MEFkTXN1bkUyOWlhUGpyVHZnb3NMdkxSb0FXaGo2aWdOYW5YTDg2c0FO?=
 =?utf-8?B?SEV4emk3QlZKeVBFUENrWHVYQk1nSjdqTjQxVEFidWZDTWc4TkJzRmFJcGpv?=
 =?utf-8?B?NFlQODJ4eVN6djRXRkhLUTlLUjg5bmdMS25pM0hyN0o4M0N0aFgvTHFMS3Jp?=
 =?utf-8?B?cFlkMzBDRHNxejltRFUzbWRLVGFXSFBpcWQwTHFDZ1l1Z0ZCQWoxclYzODhD?=
 =?utf-8?B?b2hFNWVuMWNKKzJXcmlyZm4zak9VSGUwNit4cjNFWEpjTmtkZXN3dzg1TVB4?=
 =?utf-8?B?a255Y3I5S0JMZi9sVmZ0dEgwS3Mra1RwYmRnZjRBSjRySGdoK21YWWt3bnhs?=
 =?utf-8?B?d0EwcjNhbVZzSCthWEpZc000eDZGRlIrSHArMHZnT1BpZ2hwVnEwR0VXOUNH?=
 =?utf-8?B?dEViZVNSMTZybm02cURIOFltM3BXTVExK2c5K2VaalBwWEJITW1TV2tvUUtp?=
 =?utf-8?B?b0Vza0ExZlg1L2pxQnlYaEJMMXQ1Ymd3THU0TlB0TkR1Vy9jcEJ2UkRUWG5C?=
 =?utf-8?B?RjF4aHRFOXg1SDJwQyszemkwTTdURGZlTEtVMFlLZ05vOTZLM1pCYnEyY1dw?=
 =?utf-8?B?dStmSCtHVEtaNU9obHVjakRheWVac3BzZjB5d1FLcDYvTTBIMzhLSEkyWHpw?=
 =?utf-8?B?SWRSZklISVlTcHpiWFVBT1VoejU5Q3dXVFlSUTJ6TCtMVXBWVmV0MDNiM3lk?=
 =?utf-8?B?ZVA1aDZQMmcwN2RMSlpVTHZHRDdRaW9Od0Zpc3hwRmE1ZldpYkMzRlJXckVE?=
 =?utf-8?B?dS8xRzZXMjlRT0lpd3Z1TnhvTzRxU2RPSEVjQVlrSTJOTDRmdWM0NzVLQm9u?=
 =?utf-8?B?OWdrRGlRcTlMaUdWaE9OdWNUQ0xsTk82TzN1Yy9rYXozMW84NStuSGMrS0Fo?=
 =?utf-8?B?MDVtZmQ0RFBBK2wyMEZhS0NvVW1la0RHS2k1YVo1cHV2d0lZT2s1dUEwY0hL?=
 =?utf-8?B?Rkk1STE5a1RYL2JTUHhuRFJvZHBtVk1SeGZYaVV5Y2ZHa2N4dXBaTUtjMVdF?=
 =?utf-8?B?WCtlbjlUM3VORDlDNmp0bHpsQkhLR1h1VE9jMTJ1QUU1RXdIMlVHMk9SVWhJ?=
 =?utf-8?B?TWh3MEp6Zy9iR2c5b0VkN2hSQTFwWE1uanp5WVY2a2s3UjZ0WC9ZODFzbVVX?=
 =?utf-8?B?c0t6MDdZK1FPdVpFWU91ZWNOTGJqZHQzcnMxZVl5alRoNkxNWm5aNUZ2T21x?=
 =?utf-8?B?T3FNWmU4RlNYa0RScml0eFpkRHZKWnNjUjRucnNhNDJuQ0U3aitZVm5ZTHlm?=
 =?utf-8?B?bTNTaXlHR2FWZzcyUjNpdGVlRVJBVE1Zd0hPWllmeFRlMUhQT0c2a25BclJm?=
 =?utf-8?B?Z0FSQlQ2ZFpnUkVzSXN0WGM3b1ZRWHd1SWF3ZzFxYitvb2pWNk9ZRDRFWU1p?=
 =?utf-8?B?b3NiOTE1dVNSWUVUeXROWGRCZUVOb1BLVjVNWG55WmVxeTJOOXhXbU9KUGdz?=
 =?utf-8?B?SmtjazJ4MFJWNUF2L1YyaERaYmxYNXJ1T1ZsSFp2NTlkUjR5U2tEcW93ajhq?=
 =?utf-8?B?dGtkVnUzd1J6dHNsdlNZQUZiMXJqa2tkajhvbDhjZFpYcnZPWVB5S0V2UExP?=
 =?utf-8?B?VngrMy9KVGh2TldPdWVBdHhuWkgwcDJZZFROWnhnOWh3RnVadXNZcWptNWl5?=
 =?utf-8?B?Qlg4TjJPQmcrNXNqV3Rodm04MDdPeUNibEZGVnM2VXBVU1ZoNXlCOHhrOTc5?=
 =?utf-8?B?WjFLSklKcWc0c1VwekpwTlhPbUpzUUR1K0hMcGh3bzZDSU14bW5OT3pYZzZG?=
 =?utf-8?B?Z1ZjMkZIMlQyd25rNjFDT2J1bEw1U0w2eHdPMEkyS0dsNjdmbkZEVDhpaWJa?=
 =?utf-8?B?cE9ndlRUaWhNUFFFZEtxT1hCSjRxS0tXVHVneDJQQXlDa3FBWGp0TWdLUldM?=
 =?utf-8?B?bDJkL2o4OU9OM1dncHFoaXNsb0NDL1p6TXhGenRRa2pSSUJOTlZYblRBQkM2?=
 =?utf-8?B?b0ZQUS9sTXZ4bDV5M1pRby84SVFCWFVOQ0U3QUU0WTVUQlE5T1N4Q2N0Nkpi?=
 =?utf-8?B?V05yUnRiQmhpN1NSZ2ZycDBKTy9vK1dHSGpXU2c1cms3T1pkQlJ3b01VbjN2?=
 =?utf-8?B?LzBVdFlrZVFnOG1RVTRzWG5VTTZjVmZ1RnpKVndOQXk3cXlYck9XMldKZktQ?=
 =?utf-8?B?ZWhWazdqYnlEMjlCYncvSjYzWHhFZHFWdlZuUkFrU0VpVE5CMHZGZ29Rc1J1?=
 =?utf-8?Q?gngVlmb7tDawPDvzx7?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87363f8e-bc88-44d2-776e-08df5b894f17
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:29:00.6707 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GyY+XwxXSEi/IsVwQjeCokYKutwj8Vg0GYZflZQL6JT0z+CFtyuMonbGw/ORnE4M3PPJJRjrSDAww9UJ8XkdYA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8836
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

Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>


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

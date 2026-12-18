Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5127606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 13:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hyVzazjf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 761EA10E684;
	Fri, 18 Dec 2026 13:24:13 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012039.outbound.protection.outlook.com
 [40.93.195.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6125610E684
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 13:24:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SBb6Y9Le/a4Dg6CBU7y+k2AdbbK5o4NxIXdMY7f0Nmypn+gWDwMMphEUxzhylKE55wS+7gDY5nB4lyzwgrnuBLrswE6tXjz4zyCBimEGC4031xRXWZSM1Z1yjWPMXb2Yja59lQoGOP+YMRUu3CAxgEDBZBBK4HEMGbhErV+AS2wZroO3KscyPdqrIoX/cyynqrzHosy63HwmasVdswX0OYwSnkZfBizihuKm+LJMC0WrHXam1oj6nUrVogG/d0sE6KsY4fYiAJhh1KVlZ5V+9W5oSkWM3tTfyzEW+J2sT9IeKK8m7xPNpR9QVhvOWwqgVd0/o2jTZ26NO8lBqlFMkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DYotrWx63Xp99cQCgwSj1kKTRXH1u5T2foguuG+bLs4=;
 b=q1yHk0ZasIv/o6TC2EsrgfnlPGKVHorpv0rphUeyhDRtD0pxRujqZj5y+oHRl1gHzwingxsV0RhJlseIQxBd4/1F6UgmgcAYxhLRPLfGi+nlqixWWJzOKuoRsmpFNAJxRL9U2+OSjChlhfJUYu4qm6uG+nLJ2pupu++qFaKzXfLgOoIJUJ+gV1f8PFQeotxGmZ+/3se7ZgydDJ3NAE083T7iHPaRya6MMUbuQgQArhN/hHAIVEbokTDgHjWWLbC1ZQEq3L8pqWAOxCojqoqQit0SoyX6vUU1oJxoLFzSydH99GgOXf1rUpnYl2HjMysQp3Kt2wR4vegkDnNv+NI9Xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DYotrWx63Xp99cQCgwSj1kKTRXH1u5T2foguuG+bLs4=;
 b=hyVzazjfthU+WKoa0I9TT31ThzP3kt79G0un4qvqG2Gdmwei4XTGdfqaitCYDpZkrFamUIvNZ5tcmkUrmTQrLJ6d1QGh9NwnQN0s3dQaqBhavliV/rd5swhFNbNsk35X1xl8EeFtFCQxXEsErLUpJkcVJAZeaJzy7191Jwpxjqo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB8558.namprd12.prod.outlook.com (2603:10b6:8:187::22)
 by CH3PR12MB9455.namprd12.prod.outlook.com (2603:10b6:610:1c1::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 13:24:04 +0000
Received: from DM4PR12MB8558.namprd12.prod.outlook.com
 ([fe80::1b2b:b6fc:16eb:2422]) by DM4PR12MB8558.namprd12.prod.outlook.com
 ([fe80::1b2b:b6fc:16eb:2422%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 13:24:03 +0000
Message-ID: <aa5ff509-5447-4013-a1de-3c2f838f9f4d@amd.com>
Date: Fri, 18 Dec 2026 08:24:01 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdkfd: take a process reference for the duration
 of an ioctl or mmap
To: "Kuehling, Felix" <felix.kuehling@amd.com>, James Zhu
 <James.Zhu@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com, christian.koenig@amd.com, philip.yang@amd.com, 
 Harish.Kasiviswanathan@amd.com
References: <20261214135633.964946-1-James.Zhu@amd.com>
 <2df360f4-91f3-433c-90b9-6fbacba00efa@amd.com>
Content-Language: en-US
From: James Zhu <jamesz@amd.com>
Organization: AMD RTG
In-Reply-To: <2df360f4-91f3-433c-90b9-6fbacba00efa@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YQZPR01CA0045.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:86::17) To DM4PR12MB8558.namprd12.prod.outlook.com
 (2603:10b6:8:187::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB8558:EE_|CH3PR12MB9455:EE_
X-MS-Office365-Filtering-Correlation-Id: 4557eb84-5ed1-4d63-6e12-08df5d0a2f0d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261028144727099003|261022075727099003|261021123027099003|261009223027099003|261026140227099003|261021121427099003|261102123227099003|261022105027099003|261026121527099003|6133799003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: Fy6m1RGtEkvuMJd4saZ6tppjdRkwyIeesNyxUGODZn7pBygVvsMuu136hLyW9yLYyfjwqTwPIaRNHCBwMTl+kJ/DdY07gxbON7HnwgCeWFnqK0Xcw9Reqn8D5GZ9os3ttzAE4wlalyQNwhf/iMoZLXSDl8Ky4225rdF+TPzncQFl+uk1iaqCTejppXfgHWzW45X2bI5QcZ7tXyMJJM3tvGU4qExCqoHxVQxoR/Majyx7uQlPuqGZuWiub3SWuF9a74OKhEMIKA4pFNFIkiryFB3RDq7PDSdEHC5x94tgE8HZOiLXv/aNepBTY7UNMnCRG2nu35h3+Fm/IXUEMAXIim3BbFk0GDyOcfRu9l96ohSmHGS+3fH/w0D1/dMMJtx5nYqNsJjYWVLguZkzT/ymXcOaim0mNAUxsOYlrNV385q3MRWLejdQG7sVkcRlfNdxRI1Wt5tYbYjGe9LKDJ7iKpmZIHBf0yawY3CBbSIGkamLEvjzSrXdVxTEsR9/swVL5j+eg9qyKjNb/ZTp1bnvPCIdQq1Z4ps6O89cCurY387YPWo9WZ3ApPowsJRVlpvhJI9+jKFDN/HQ2yM2oFyGW3Q+pz0/wPUOyZEaUZo8952IfMzrFms5CiPjML0uAsOFazPAwqEeHBcO9VkV0ioLUjMxd1OQLAIdQwbo1bAyaOo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB8558.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022075727099003)(261021123027099003)(261009223027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(6133799003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aWFxMHQyd1loTnVlWndCQ3lVS2NuK0JqcEdNSHlUdkVmMDQwbHFUMWNoNVpH?=
 =?utf-8?B?ak5yeVM5MXJ3TE1Jb2RiZm9ZOWtsRjQxaTI5S2VqaGxyK0c3MWt1TDZjU1Bl?=
 =?utf-8?B?YW9ZQ3IwaWdlSVVZZFY0cksvNHVreTJZMG04eEN2Q0VXMTl0Qmtmb282MUp2?=
 =?utf-8?B?RDVBRmwvaERxWTNocHh0UDdzb2xZSDNWa2gxYWo4UG16QVJ3ZzV6c2NUWTlq?=
 =?utf-8?B?NG4vTVU3VDA3eVo4M3MzZUxDaldWSFp2TGJhUTAzOVRZMEtrY3M3YnY1T0lZ?=
 =?utf-8?B?Y0s4c1FSeFJkb2FXR2hRRFA5eXZrM0g3akZ6T2M4ZG5MY3l1R2tGRFR0TVlM?=
 =?utf-8?B?d2wyUytWMit0c3Ura2lwOVNUclFBa0F5dXdXMWpleGtLRDVpOW84N0VXSjlS?=
 =?utf-8?B?c1dISUdRd3ZXS00reEFBNFBWZ0NXbSswUlFDNkJyK1cySzlnR2Y3NkxqN1Aw?=
 =?utf-8?B?ZHpJVXFTTDhqOG1iQjB5T2hwOU9VUEQwbThjNGFWb2ZuUWxYbjcySjgxSjVD?=
 =?utf-8?B?OHd4c1NzZGNLVmhPei9KNHFrNmhUK05Vc25Za0NjU05PMDh4RkxPS3Q4WklG?=
 =?utf-8?B?a1Q1cnphY3BSbHJkR2Q2dkhkOVhkcjFTeWttTm5mb25QcnpQdE0xOCswOGR0?=
 =?utf-8?B?VkVVOXNTUEJ1UlVVeUNTQ1RIek9KVllNbjFENUgwb0l4Zks2eDc0c2ZHSEJq?=
 =?utf-8?B?S2x3MmJFVGpLakpvZytHdVUxdTRIVVdNc2YyT0JEbjI3YloxRUgvdnMwVVhp?=
 =?utf-8?B?VjZTWFVPT0pBa09sZGVGQ3UyNUprUUpBWkd2VEVjTm5CaXdvZm5pZzFjRHc3?=
 =?utf-8?B?clN5MTVUNExkclRQditiSWFQWUFpSDc2aW1nRlB0VVRCdWxSTzVHQzhaU0Rj?=
 =?utf-8?B?QzZOQm5iSmhQK3FJbmlNcXFvSUlUN0V6WnllM1B4ZmowMmpzM09FcW5qZHhW?=
 =?utf-8?B?N0xnSm9KUEpOMDlnbDFENE9nd3RjeEFLTlRyVTZoeXBZcXNrTDBNSU1HL0py?=
 =?utf-8?B?ZCtHZTBVUG9EcUVMVUJyeHZhZEk0Ym9VY0Z2aFVaK3lLVUl6ZjVXdlpLU2hZ?=
 =?utf-8?B?NkFWaS9vM1RwK2huNk1TZFk3QkYvYnV6a2wwVFJoNktzaUdWSS91eTQ2MXkz?=
 =?utf-8?B?NnlwYTJsTmh2RUhYOFNubHRCdlg2cHcvZEJIZ0xWU01pWm9NSjlZMmpjckd4?=
 =?utf-8?B?S1ZNcW1CcEpNZ09Gd3pNZ3dCbUxtbHc4eTdhc0sxbzF2eXJlM0xjblFLZ3VX?=
 =?utf-8?B?bFhYZ0hFZUN0UU5iNjBMYk5iaU1YSUswenN2cVFvOGt4RC9NZ05JZWZOcmlR?=
 =?utf-8?B?RWROb2tRaUNzRElzVjJWYnFqamRIUDB2cm1TYnY1MUZMTDJLNktFRm1RYlk5?=
 =?utf-8?B?ZXUrZDdjQUhtM24wNnJBcnBER085VzNvbnRXakJ3MFduUUcwaU1Ob3I2Z0Fm?=
 =?utf-8?B?WEszNi96eTArNXBpV2F2Y0Z6cVVQWWt1dmtRMExCMmEzek5RNVZJRDd4ZHBZ?=
 =?utf-8?B?WlRGVDRpNXV1M3dOK1B5ODArUXJER0xxRmJDZ3g5NkM4emk5dlN4amF3MUgv?=
 =?utf-8?B?TFZ0ZGl0dlBOMWZ5ejloYW9RUFVEd1cvMEV6RGRLcEpTUUVVazgydTdtTXZz?=
 =?utf-8?B?OFpkeTYvTGRmSEF2Z1d1bXF5WlpqbC9TcXcwaEY4Z2Q3dEdrK1hmNGpOZzI2?=
 =?utf-8?B?NkhyOWNZbUlSbHV3a3M2eEhJVlpONExOYjVoSzYvL1R2VG95WnBDR1RKNG85?=
 =?utf-8?B?TVdBTS9TbW85U0lORmVpSk9seHIvdUZYSXVFL0diTHYwZnY1czZhVjJPdU5Y?=
 =?utf-8?B?ZXBsVWU3L0pKRHdLRFQySDIvc01hUEVEbU16ZWMrYUVYcW1XQkVRbUZac2l2?=
 =?utf-8?B?eHZ1YUNab0RRaFBFeXNNbm5jVGsvNEdtdEJwZGIxTDIwdXF1MVV0b1diWDhE?=
 =?utf-8?B?Ti8wZlZ2b3ROVzZ3ak01ZWMxSTVLazJZdWJNRGRiRHR0NFk1YXNDZXF1RXI2?=
 =?utf-8?B?L21RNCt1QmVoSHZsaGUvSDhzZzdUbFlWcXgxN2hMOTdjVW1kV2VMYUNwWVI4?=
 =?utf-8?B?RTFaTnMrSVlmM2xDTzVjMFNVZXl0d016YVNrSlQzTW1qYXdlNmxyZnp0NlBI?=
 =?utf-8?B?Tkd0L2E4ZnR6L3VaMlVvUUZOclFIMExORVdGcEFRL2xPZytLYitUaUk4VkJx?=
 =?utf-8?B?ZUEvcUJoZVFEMXRFUTNtUG9yWDYvZ0FBcFNhSldpU0RhRXZ5QVgxT3FjTGNT?=
 =?utf-8?B?c0NFMmNDYzRqNm5iQ0pVdklCSjhuUzlkdzJEcDBSZnFyeURpbE4vYWJDTjRw?=
 =?utf-8?Q?443wtQOeRaC7x8VbLl?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4557eb84-5ed1-4d63-6e12-08df5d0a2f0d
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB8558.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:24:03.2607 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yFOJkIV091wjG73i/TPZFXdzaLB9Ukj8gurwHUEQRKH2szmd1TbVQJ8/odW+CWKm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9455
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

Thanks!

James Zhu

On 2026-12-16 10:28, Kuehling, Felix wrote:
> On 2026-12-14 08:56, James Zhu wrote:
>> kfd_ioctl() and kfd_mmap() use the kfd_process stored in
>> filep->private_data without taking a reference of their own. They rely
>> on the reference that the file holds.
>>
>> AMDKFD_IOC_CREATE_PROCESS replaces filep->private_data with a new
>> kfd_process and drops the reference of the file on the replaced one. A
>> thread that read the old pointer before the replacement can be left
>> with a kfd_process that has been freed.
>>
>> Take a reference on the kfd_process in kfd_ioctl() and kfd_mmap() and
>> hold it until they are done with it. The kfd_process read from
>> filep->private_data can lose its last reference before the caller got
>> its own, so read the pointer and test the reference counter under
>> rcu_read_lock(): kfd_process_wq_release() already waits for an RCU
>> grace period before it frees the structure. A reference counter that
>> dropped to zero means that the pointer has been replaced, so read it
>> again.
>>
>> kfd_ioctl_create_process() read filep->private_data outside of
>> kfd_processes_mutex to check it for NULL. It is never NULL for an open
>> file, and the read would race with the store of another thread now.
>> Drop it, the check under the mutex is the one that matters.
>>
>> Fixes: cc6b66d661fd ("amdkfd: introduce new ioctl 
>> AMDKFD_IOC_CREATE_PROCESS")
>> Signed-off-by: James Zhu <James.Zhu@amd.com>
>
> Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
>
>
>> ---
>> v2:
>> - Trim the commit message.
>> - Drop the second patch, it is not needed after commit 235add45a049.
>>
>>   drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 72 ++++++++++++++++++++----
>>   drivers/gpu/drm/amd/amdkfd/kfd_process.c |  5 ++
>>   2 files changed, 66 insertions(+), 11 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c 
>> b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>> index e1c79277e57b..734621d19594 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
>> @@ -223,6 +223,34 @@ static int kfd_open(struct inode *inode, struct 
>> file *filep)
>>       return 0;
>>   }
>>   +/*
>> + * Get the kfd_process of an open file, with a reference on it that the
>> + * caller has to drop with kfd_unref_process().
>> + *
>> + * The reference of the file is not enough to use the kfd_process:
>> + * AMDKFD_IOC_CREATE_PROCESS replaces filep->private_data and drops the
>> + * reference of the file on the replaced kfd_process, while other 
>> threads
>> + * can be in an ioctl or mmap on the same file.
>> + *
>> + * The replaced kfd_process can lose its last reference right after the
>> + * pointer was read here. kfd_process_wq_release() waits for an RCU 
>> grace
>> + * period before it frees the structure, so the reference counter 
>> can be
>> + * tested under rcu_read_lock(). When it already dropped to zero,
>> + * filep->private_data has been replaced: read it again.
>> + */
>> +static struct kfd_process *kfd_file_get_process(struct file *filep)
>> +{
>> +    struct kfd_process *process;
>> +
>> +    rcu_read_lock();
>> +    do {
>> +        process = READ_ONCE(filep->private_data);
>> +    } while (process && !kref_get_unless_zero(&process->ref));
>> +    rcu_read_unlock();
>> +
>> +    return process;
>> +}
>> +
>>   static int kfd_release(struct inode *inode, struct file *filep)
>>   {
>>       struct kfd_process *process = filep->private_data;
>> @@ -3351,7 +3379,7 @@ static int kfd_ioctl_create_process(struct file 
>> *filep, struct kfd_process *p, v
>>       struct kfd_process *process;
>>       int ret;
>>   -    if (!filep->private_data || !p)
>> +    if (!p)
>>           return -EINVAL;
>>         /* Each FD owns only one kfd_process */
>> @@ -3370,7 +3398,8 @@ static int kfd_ioctl_create_process(struct file 
>> *filep, struct kfd_process *p, v
>>           return PTR_ERR(process);
>>       }
>>   -    filep->private_data = process;
>> +    /* Pairs with READ_ONCE() in kfd_file_get_process() */
>> +    smp_store_release(&filep->private_data, process);
>>       ret = kfd_debugfs_add_process(process);
>>       if (ret)
>>           pr_warn("Failed to create debugfs entry for the 
>> kfd_process, ret = %d\n",
>> @@ -3383,7 +3412,9 @@ static int kfd_ioctl_create_process(struct file 
>> *filep, struct kfd_process *p, v
>>           pr_warn("Failed to create sysfs entry for the kfd_process");
>>         /* Each open() increases kref of the primary kfd_process,
>> -     * so we need to reduce it here when we create a new secondary 
>> process replacing it
>> +     * so we need to reduce it here when we create a new secondary 
>> process replacing it.
>> +     * Threads that are in an ioctl or mmap on this file hold a 
>> reference of their own,
>> +     * see kfd_file_get_process().
>>        */
>>       kfd_unref_process(p);
>>   @@ -3692,7 +3723,7 @@ static const struct amdkfd_ioctl_desc 
>> amdkfd_ioctls[] = {
>>     static long kfd_ioctl(struct file *filep, unsigned int cmd, 
>> unsigned long arg)
>>   {
>> -    struct kfd_process *process;
>> +    struct kfd_process *process = NULL;
>>       amdkfd_ioctl_t *func;
>>       const struct amdkfd_ioctl_desc *ioctl = NULL;
>>       unsigned int nr = _IOC_NR(cmd);
>> @@ -3729,7 +3760,11 @@ static long kfd_ioctl(struct file *filep, 
>> unsigned int cmd, unsigned long arg)
>>        * that opened /dev/kfd can use the file descriptor. Child
>>        * processes need to create their own KFD device context.
>>        */
>> -    process = filep->private_data;
>> +    process = kfd_file_get_process(filep);
>> +    if (!process) {
>> +        retcode = -ESRCH;
>> +        goto err_i1;
>> +    }
>>         rcu_read_lock();
>>       if ((ioctl->flags & KFD_IOC_FLAG_CHECKPOINT_RESTORE) &&
>> @@ -3816,6 +3851,9 @@ static long kfd_ioctl(struct file *filep, 
>> unsigned int cmd, unsigned long arg)
>>       if (kdata != stack_kdata)
>>           kfree(kdata);
>>   +    if (process)
>> +        kfd_unref_process(process);
>> +
>>       if (retcode)
>>           dev_dbg(kfd_device, "ioctl cmd (#0x%x), arg 0x%lx, ret = 
>> %d\n",
>>                   nr, arg, retcode);
>> @@ -3856,18 +3894,14 @@ static int kfd_mmio_mmap(struct kfd_node 
>> *dev, struct kfd_process *process,
>>                   vma->vm_page_prot);
>>   }
>>   -static int kfd_mmap(struct file *filep, struct vm_area_struct *vma)
>> +static int kfd_process_mmap(struct kfd_process *process,
>> +                struct vm_area_struct *vma)
>>   {
>> -    struct kfd_process *process;
>>       struct kfd_process_device *pdd;
>>       struct kfd_node *dev = NULL;
>>       unsigned long mmap_offset;
>>       unsigned int gpu_id;
>>   -    process = filep->private_data;
>> -    if (!process)
>> -        return -ESRCH;
>> -
>>       /* Same check as kfd_ioctl(): refuse a fd inherited across 
>> execve() */
>>       if (process->lead_thread != current->group_leader ||
>>           process->mm != current->mm)
>> @@ -3901,3 +3935,19 @@ static int kfd_mmap(struct file *filep, struct 
>> vm_area_struct *vma)
>>         return -EFAULT;
>>   }
>> +
>> +static int kfd_mmap(struct file *filep, struct vm_area_struct *vma)
>> +{
>> +    struct kfd_process *process;
>> +    int ret;
>> +
>> +    process = kfd_file_get_process(filep);
>> +    if (!process)
>> +        return -ESRCH;
>> +
>> +    ret = kfd_process_mmap(process, vma);
>> +
>> +    kfd_unref_process(process);
>> +
>> +    return ret;
>> +}
>> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c 
>> b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> index 7fc09674a3bd..6bf9d93ab512 100644
>> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
>> @@ -1380,6 +1380,11 @@ static void kfd_process_wq_release(struct 
>> work_struct *work)
>>       /* Signal the eviction fence after user mode queues are
>>        * destroyed. This allows any BOs to be freed without
>>        * triggering pointless evictions or waiting for fences.
>> +     *
>> +     * The grace period is also what lets kfd_file_get_process() 
>> test the
>> +     * reference counter of a kfd_process that was replaced on its 
>> file:
>> +     * it must start after the last kfd_unref_process(), which 
>> queued this
>> +     * work, and end before the kfree() below.
>>        */
>>       synchronize_rcu();
>>       ef = rcu_access_pointer(p->ef);

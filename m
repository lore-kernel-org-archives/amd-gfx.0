Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408DC606A690
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 14:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LqAQ+MNv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D961210E40E;
	Fri, 11 Dec 2026 14:58:48 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012023.outbound.protection.outlook.com [52.101.43.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9099110E40E
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 14:58:42 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iMD9O3A5a0Tj7aqTURhK1nFfUNdMjopb/omUs67Yc4agpn8FwJD5Tsze3tDJem2bpFzcAZRCXV4fwUR8FKN3ddcVWr8kFHTUwgFsCIGr8rR+ko4YJm+/izVqqZwhG0ZdOfWzp56KfeOIdHqmM5JmL/2/8v45qiQjG8jtw+WnR7qqm1UDWk+gsBhXEYY0GMky7/eRJvE7oZN1Zd/vIhZ2ocXKqe76aMEC/xdL06TzC7RwcXyNz7P98tP7tRw4/mE8Dcyg70OoHcxkAGrzFb8ggU5n6QbZUd+7xmfdyqcncbbKisZ3Wig2PO6P9kyRXXADGAstzWGXk2Z4gJI1r45iIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K31gUSoutvcWzjtfMoJj1ZkP87KX8J0wpHQd01KTo24=;
 b=l+6vx5Pl89Xm4eZpXeXgBwpKWDCSTtrl3QF+5cvaok5cOss22K7chEvSBzUbOFJuFUDvqadu3yB56Hm0Gh0plJmV8wjnqp1dsDZ+TqY8B/dfHweWq39Gv7gDLB8Rm7qwB+lsoe2Nh6UUNW0TTK+pYZpeTi+Y/Th12pd0jRkK2XrlAMOv4dstJJKAp1ElxSa18YiqlqnWwrbQTm0zX5gggdeREqnM4HpppnygD/yLk0BQIzYUkqKzdsdvWWE1YE281nCZwr2nY0pTIfY4CyySG19yN4J3VpBz0d3jfQBUrpUi2Z4CJJ3Jpxewr49f7MPxCAH2AadFK7R04NLjEqZmKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K31gUSoutvcWzjtfMoJj1ZkP87KX8J0wpHQd01KTo24=;
 b=LqAQ+MNvAVRtTFQixZUHf/A6Yd7ncEAHdqzEBQBg5LLO/Qg6nmcEAjjadhUgvoKaS/ocwfEj4BRYAKk+qOxvTi1Fgmau2QO44dvPyfWnX3voY7EOvzjBehnPqWkCPk+g2b0qJSpeaqjG+xmFnLgPwTMev3TJYq//MSvU6jqu2Ws=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5167.namprd12.prod.outlook.com (2603:10b6:5:396::10)
 by SACPR12MB553146.namprd12.prod.outlook.com (2603:10b6:806:542::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 14:58:38 +0000
Received: from DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c]) by DM4PR12MB5167.namprd12.prod.outlook.com
 ([fe80::4588:54c1:bc29:2c7c%7]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 14:58:38 +0000
Content-Type: multipart/alternative;
 boundary="------------cfqzF5mKOcT50ypeN8A7Q4Jo"
Message-ID: <aaf26e62-05dc-46c5-916e-ef696b5d8dcf@amd.com>
Date: Fri, 11 Dec 2026 09:58:36 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdkfd: reject KFD fd inherited across execve
To: Yongqiang Sun <Yongqiang.Sun@amd.com>, amd-gfx@lists.freedesktop.org
References: <20261210175653.2139458-1-Yongqiang.Sun@amd.com>
Content-Language: en-US
From: Philip Yang <yangp@amd.com>
In-Reply-To: <20261210175653.2139458-1-Yongqiang.Sun@amd.com>
X-ClientProxiedBy: YQBPR0101CA0097.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:4::30) To DM4PR12MB5167.namprd12.prod.outlook.com
 (2603:10b6:5:396::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5167:EE_|SACPR12MB553146:EE_
X-MS-Office365-Filtering-Correlation-Id: 78a63589-99f9-4fff-4864-08df57973cbe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|11063799006|22082099003|18002099003|8096899003|10067099003|56012099006|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: HVWZdu6eiCnxK+YnwKh5NwahR/jd4SFz/gxjaYnatugrGYKi/7nkYD1KcAkLyGh8ECM5pxiny8nRqETWEcQUG5/lmswKqLsXgHQ5eeV98dL3niov+W3XNLGzz6HVkoWhihegjTM6KS6wjlguFT61MTkQmpw413EXKsBIvztDj6wiotZIx7rwP16+Vt/R42rcEenBpkiRaGtlMP0UN5JurXjmk4B6pc+BjO+Z8nX6Y5uO3p5O4zv+lHgIJLL4Sxu1cr2ShScDpyqmX87fFv8E/LDtAQnIIOkZ6W2Urd6KJ5+dzoPYP3t8PbtxaWHxJ18fWrPjz6Gmv9/LlwV7PhAboR7K8QURy6KWU+tQDmcFCjSGkvb3/J5h/yoBBvcx2J1xK5gRPd/iEsrmA40uPOT6pwgkXZtFMqCkOjJo8iwLo/76TIICK08VNZR6yUxuIKnhPIlQy80f3x5fXuBAyxsAV2GsS7uAQ+9V87B4rdP5PtDQ4aq+wNGrRr5XlCuNbh4B68b7hadAJG2a49+VM7uoGJ78ppb+nfsh5bsOk3KbBoEVkvBEWVlxEQPzW+6OvQ2MxQWqE8TW1rLjR3RXMeeyU/tpIpMMnTPStd6FNKnDqkBVWN5fEeGtMqN3i3/j3uerxn426QeGcFhI4Kx6qnh7R+oNSxXfaz3Wnc/zWFTq9rI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5167.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(22082099003)(18002099003)(8096899003)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QmRHSFpUOCtUMVFDTExLZFR3b0FlT0tuOWdQeW0rZ0FPdjV1Slo1Ky9kY2xC?=
 =?utf-8?B?ZmtldlVqNlp5TU9pdnJFRDhudnlGdUlmaVQwK0ttQVFHUU5YSThKc2RLVStm?=
 =?utf-8?B?R3V6bHFieEJFdjlCU3dYc3Y4Z2ZMZnRQbENtb29xNXlldUJFNlBYdCtEbU10?=
 =?utf-8?B?N1BhemxvWUs2MU5sVCthSzd3dWZRNEVxUEF5RGRwcjBXa2p5Y2UvbXBvVEo5?=
 =?utf-8?B?ZHU1OUFndGxJenhodS8ycnIvMjhmOUFNSURFb05vdUJUZ1FwdGZBMlloM2p4?=
 =?utf-8?B?ck9IZk5rVk4vQnFVQ1p0bmVjdGNRaU42R2JpQW54c2tvZVp6bDdsZzhJOThX?=
 =?utf-8?B?RUx0OW5vdXpOR3E3WXBsMVVLYjNjenl3ODlYTCtoZUxhWFlzWUE0NGp4S2NB?=
 =?utf-8?B?cnVwcmVPT3VjQmFuMXNnbmRFMnkvaitFK1dtNnRMS3U2c0tiNVBkZit4ZmFE?=
 =?utf-8?B?SGNjN0kwZm1YVEVxQUhjSnMySnRXelgyRndTQW5TUkpoVkV1Um9hem1qQVZn?=
 =?utf-8?B?UE93bmdkZVNZaFVRS3RyTjFSbk41bkZOUzFzdEY4VVpHbHd2WDZmUWlwSWo2?=
 =?utf-8?B?MzZGZlM4YzZNenVqSHJwOXI1Ty8zMEhRR3BydURDZEFmdXBBdE9hMG1SU0VW?=
 =?utf-8?B?WXRIeEpCQ0ZKYTBVNGk1UzNrOFVMVVVGUFJQWGhPTGRWUDU5WVh4U0R6aHFK?=
 =?utf-8?B?eVo4ZnpsZDIzUklBTGx5MjBPUTRTQ2VMUnEvMjExK2VCU21MbGpJK2tkVG9v?=
 =?utf-8?B?ZG54SnBEdVBUU0ZVWjhzakplc3BhQXlWcjFJZk5YbkhjVVBkVHdYb3ZKa0Fh?=
 =?utf-8?B?OEtkODVTMmM0SkxWUnJSSCtDTCtxWTc0UDU1ZGNrQnVMOUQremd0ZWNvMnZU?=
 =?utf-8?B?d3lGa2l1aUlBdTM1MG5NOHRLK0J4NXk2TzRpdGtCMkwwK3QwbTFXclJTWnZ1?=
 =?utf-8?B?WmNHK1VwQTAwV1lNQ3orMVVnNXJRSUc4RU1HTFRsYk05clQ3aDZsU0NxTm50?=
 =?utf-8?B?akRLbkNSR3R2eXU3QkQ4b3FQVTJuQTFWOFNpaFIxVHBrRmtYMzBQbnNJTTdM?=
 =?utf-8?B?OGkxR0l0aXdCMzZTRzFSSGpmN3BjTWNYc3YxTE1kd05POEYzVGRteXluOWhn?=
 =?utf-8?B?aFM0NFhZTmEzdzN0V3NkVGQwTWhWb3pjWHZtcWpEaTJlTmJ4S1ZjcDU1UU5w?=
 =?utf-8?B?QzQ3ZDgwemltRkRXUVNUeDhSQUFPL2kwcnY3NWduUU9RcW5pYTE3K2o1aHFC?=
 =?utf-8?B?b1dBL1NMbkRsdk5MSmc2YlhJZ2pQaDNBM0NXY0RMR2hGRHlmcFJrYnE4RFpI?=
 =?utf-8?B?M0VXaVB3VTJPcERaVGR1QlBOc21RSXNqdVdmbDJVdWVWaG51eTZmU1NobXNm?=
 =?utf-8?B?YURRc3N5Uk02MVBiMTJGeWVBOEF4VUZjZFpYK2ZsdVhiSEd4d1c2NStrVEo5?=
 =?utf-8?B?SGk5TTcrQnNHSmR2L3ZPNTViM2FyVFJLbC91TjFUY3ZtajE4Qy8rNnpqNzZP?=
 =?utf-8?B?SUprTk11amVNZ0xqamZ3MmZKOFhFRGI1VFpqazhoaTNIdk81bzFNMUdXUWZK?=
 =?utf-8?B?eXJXaENzZXBiMGRWYTFtc3R6M2FRYkgydy93Rnp0NWMwTkhaRFA5N3k5bkN2?=
 =?utf-8?B?TVV4Nk5MUW4xcUJLWC9VNklEd2M4UTF0LzFMVzJvUTUzMEUrUVFHUVlXRlpr?=
 =?utf-8?B?enUrcFJMemRUcHo2RVRDbElGN3ZLc252NVgyT3pSS281S21rVmYwc2VDaEQ5?=
 =?utf-8?B?TFJpeWNGVytKRXlQYmhySC9KSG5ueVlLejJuTWlxcTBSZFFSNnJsZlNNVm8w?=
 =?utf-8?B?Z1k3dWlDSS9PWW1UU3NCZmh1SzN4Q3FvdnQyODNrY08vd2pBM1ZpWGd1QmlH?=
 =?utf-8?B?RjdOUjdjc2dYYm95cExLY3dKZ2hwWGt1WjBGb2xxaTU4VkpUM252WkYrRldx?=
 =?utf-8?B?YnJDQlFrSXlYTUZTSGtFTlhWRVZoaG9RUUtVOGM0N2Vkei9GRE5uaXhyZGdW?=
 =?utf-8?B?RUR5aW54SU14UEFQV2UrNmZGZ1E0SW9IR0s0RFRxN080K3pHUTc0eGxUamJx?=
 =?utf-8?B?Vm1rVjlCTVUxVWpTVkQwbk1NNjZnOGROUzE3VEVwcjh3SWtEa0tHdFlrUk1n?=
 =?utf-8?B?YmY2VmdhUm9kQW5vU3MyN2dtZ1c5dklvNGZDSGY5K0VINVV0NVcwczRHWlVt?=
 =?utf-8?B?Snkrdk5lN2FGaXh1azlMbTF3ZEpqVUxEVThnVjN0dVd6TzNldnUrOTBJc1hP?=
 =?utf-8?B?NVYxaVdmcGtrcWQxUUxYeEh3Y3gwWEJDOGwzcGJuZStwUUpUMGh1RXhDelRl?=
 =?utf-8?Q?Aj7TlOgt+QGzC/3k/Q?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78a63589-99f9-4fff-4864-08df57973cbe
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5167.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:58:38.3619 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OokrkS8HDRqHNSocXXqITfzALEH4mQraSHWAuUMsXg1s6JSpggUxhkYwCLcWD1iO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SACPR12MB553146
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------cfqzF5mKOcT50ypeN8A7Q4Jo
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026-12-10 12:56, Yongqiang Sun wrote:
> A /dev/kfd fd opened without O_CLOEXEC survives execve() of the group
> leader. The old mm is then released through the MMU notifier, which
> destroys the process queue manager and sets p->mm to NULL. kfd_ioctl()
> and kfd_mmap() still accepted the fd, because they only checked the
> group leader.
>
> A later AMDKFD_IOC_CREATE_QUEUE then reached find_available_queue_slot()
> with a NULL queue_slot_bitmap and oopsed in find_first_zero_bit() with
> p->mutex held. The mutex stays locked after the oops, which can block
> the release worker. Reproduced on a Navi 33 with the unpatched module.
>
> Require process->mm to match current->mm in kfd_ioctl() and
> kfd_mmap(), so only the task that owns the address space can use the
> fd. This also covers a clone(CLONE_VM) sibling that keeps the old mm
> alive after exec.
>
> Signed-off-by: Yongqiang Sun<Yongqiang.Sun@amd.com>
Reviewed-by: Philip Yang <philip.yang@amd.com>
> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 15 ++++++++++++---
>   1 file changed, 12 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> index 345e46b7cf1d7..e1c79277e57b4 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
> @@ -3737,8 +3737,15 @@ static long kfd_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
>   		ptrace_attached = true;
>   	rcu_read_unlock();
>   
> -	if (process->lead_thread != current->group_leader
> -	    && !ptrace_attached) {
> +	/*
> +	 * The fd must be used by the task that opened it, with the address
> +	 * space it was opened in. A fd that survives execve() (no O_CLOEXEC)
> +	 * keeps the group leader, but current->mm is then a new mm and the old
> +	 * one is torn down by the MMU notifier, which also destroys the
> +	 * queue manager.
> +	 */
> +	if ((process->lead_thread != current->group_leader ||
> +	     process->mm != current->mm) && !ptrace_attached) {
>   		dev_dbg(kfd_device, "Using KFD FD in wrong process\n");
>   		retcode = -EBADF;
>   		goto err_i1;
> @@ -3861,7 +3868,9 @@ static int kfd_mmap(struct file *filep, struct vm_area_struct *vma)
>   	if (!process)
>   		return -ESRCH;
>   
> -	if (process->lead_thread != current->group_leader)
> +	/* Same check as kfd_ioctl(): refuse a fd inherited across execve() */
> +	if (process->lead_thread != current->group_leader ||
> +	    process->mm != current->mm)
>   		return -EBADF;
>   
>   	mmap_offset = vma->vm_pgoff << PAGE_SHIFT;

--------------cfqzF5mKOcT50ypeN8A7Q4Jo
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body text="#000000" bgcolor="#FFFFFF">
    <br>
    <br>
    <div class="moz-cite-prefix">On 2026-12-10 12:56, Yongqiang Sun
      wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261210175653.2139458-1-Yongqiang.Sun@amd.com">
      <pre wrap="" class="moz-quote-pre">A /dev/kfd fd opened without O_CLOEXEC survives execve() of the group
leader. The old mm is then released through the MMU notifier, which
destroys the process queue manager and sets p-&gt;mm to NULL. kfd_ioctl()
and kfd_mmap() still accepted the fd, because they only checked the
group leader.

A later AMDKFD_IOC_CREATE_QUEUE then reached find_available_queue_slot()
with a NULL queue_slot_bitmap and oopsed in find_first_zero_bit() with
p-&gt;mutex held. The mutex stays locked after the oops, which can block
the release worker. Reproduced on a Navi 33 with the unpatched module.

Require process-&gt;mm to match current-&gt;mm in kfd_ioctl() and
kfd_mmap(), so only the task that owns the address space can use the
fd. This also covers a clone(CLONE_VM) sibling that keeps the old mm
alive after exec.

Signed-off-by: Yongqiang Sun <a class="moz-txt-link-rfc2396E" href="mailto:Yongqiang.Sun@amd.com">&lt;Yongqiang.Sun@amd.com&gt;</a></pre>
    </blockquote>
    Reviewed-by: Philip Yang <a class="moz-txt-link-rfc2396E" href="mailto:philip.yang@amd.com">&lt;philip.yang@amd.com&gt;</a>
    <blockquote type="cite" cite="mid:20261210175653.2139458-1-Yongqiang.Sun@amd.com">
      <pre wrap="" class="moz-quote-pre">
---
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
index 345e46b7cf1d7..e1c79277e57b4 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -3737,8 +3737,15 @@ static long kfd_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 		ptrace_attached = true;
 	rcu_read_unlock();
 
-	if (process-&gt;lead_thread != current-&gt;group_leader
-	    &amp;&amp; !ptrace_attached) {
+	/*
+	 * The fd must be used by the task that opened it, with the address
+	 * space it was opened in. A fd that survives execve() (no O_CLOEXEC)
+	 * keeps the group leader, but current-&gt;mm is then a new mm and the old
+	 * one is torn down by the MMU notifier, which also destroys the
+	 * queue manager.
+	 */
+	if ((process-&gt;lead_thread != current-&gt;group_leader ||
+	     process-&gt;mm != current-&gt;mm) &amp;&amp; !ptrace_attached) {
 		dev_dbg(kfd_device, &quot;Using KFD FD in wrong process\n&quot;);
 		retcode = -EBADF;
 		goto err_i1;
@@ -3861,7 +3868,9 @@ static int kfd_mmap(struct file *filep, struct vm_area_struct *vma)
 	if (!process)
 		return -ESRCH;
 
-	if (process-&gt;lead_thread != current-&gt;group_leader)
+	/* Same check as kfd_ioctl(): refuse a fd inherited across execve() */
+	if (process-&gt;lead_thread != current-&gt;group_leader ||
+	    process-&gt;mm != current-&gt;mm)
 		return -EBADF;
 
 	mmap_offset = vma-&gt;vm_pgoff &lt;&lt; PAGE_SHIFT;
</pre>
    </blockquote>
    <br>
  </body>
</html>

--------------cfqzF5mKOcT50ypeN8A7Q4Jo--

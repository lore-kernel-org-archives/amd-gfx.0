Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF29A606A6BD
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 15:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ypHTkZYa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74AC91137C1;
	Fri, 18 Dec 2026 15:09:53 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011057.outbound.protection.outlook.com [52.101.52.57])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E5B601137AF
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 15:09:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YQTOoQndW1Oz+TiIanXa33iFMRoBnEZcf50Z05NuV/NMdiOyGXA8RDMfE2nFh2zxR8hrTnRiWUjsOsql03t8B/dMmN4Qz0eFvBmXZFnZpYzsW8q6hSs8z6opSRfHL9YwnhR+GvtZBBgU8mgx606KoICDzkR6jHkQ1eF9gFkPi0zCQIRbnZAZp7eW+ohjQiJMNAimP0NgvQefc0KqFrkSKBAOb1joZLUwMkuQttMOrquNOoROwPgWUh0tEu+NC/ER2wSOVJVU6U1oDyIeChDM6258Cox0vA6SqleQ9hpPzaW6SeMGZBUKhvXEE4rMFshTwgHfvvvzWRW6SqffQLR4dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LYGoROjrQYsODrbi1JiyzgRJ96MqHtDR5mb9uNBM4H4=;
 b=lisT3/M6GUG3YCT9+7S5ROv8xA7BP7wAZuCfm6CnaM3UgLHyhOZi+/f//Hlx+4BbDqWlPjPBxEKO68EHn8fnEbSHojOlYNTC7r9IR+RktaDJftYmgAS5BoIDzEZXS3ei2rkInTWBBoEiNJ1HUK64yQtOaZQf/64laRmyD1e+WtS3ylV1u8TnHcVjgFhex5AxLrdI4pON62YY5YAHmA1pd84O2DiaR8nER9qVYxio5K8uCli3WX6qWpHQlzQdpwDz671l0VaP9yXQ43Jbidj5aoKW9HMXHVEzNxUWYk81u9l5oFTDn3rJXMPujy5903LoopaqR5WQXUJlxGEKeNrfmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LYGoROjrQYsODrbi1JiyzgRJ96MqHtDR5mb9uNBM4H4=;
 b=ypHTkZYah8xodh2PX0wg6HWJZlMlfWMB1nRYKUkNwIfA/x4w0mU5IghSUoFRjbYTP+8u67VIXaefg1Cm8bNoeRwWJeFgOoq4qh3SODv1CvTwkwo/+kj2m585mvi6jFH3013poA9JNiyJ1z4vYSnJswpABEj29rExz/K/rqvmwMI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SJ2PR12MB7918.namprd12.prod.outlook.com (2603:10b6:a03:4cc::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 15:09:43 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 15:09:43 +0000
Message-ID: <98d612a7-2137-4bed-826c-bbc4ad4b8b5f@amd.com>
Date: Fri, 18 Dec 2026 16:09:39 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] drm/amdgpu: Check for null ttm before some
 ttm_to_amdgpu_ttm_tt
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Zakaria <zakaria.belkadi@inria.fr>
References: <20261218142442.53824-1-tvrtko.ursulin@igalia.com>
 <20261218142442.53824-3-tvrtko.ursulin@igalia.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261218142442.53824-3-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0424.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d1::17) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SJ2PR12MB7918:EE_
X-MS-Office365-Filtering-Correlation-Id: bfce6a4d-5834-4cfa-f41b-08df5d18f1db
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|11063799006|56012099006|4143699003|6133799003|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: /0i845YDdoC6UEDJD9hcYpv5sCSOsaiHhjEfB2Li2ktn1lWLFY3WBXiw7Z6JPP+WlizIszz0GbHOXVLGZyq7KNeVJCe+l9LhSr7QtE6pSdd+PkJTO3326fSeoS1IiCN1D/YoYhPxCip130EehCRylikxmEeAVFfuk2xvmzFBaIiKvvuBWEqNTLjN1r+glyQJn4eJUyLm1LD9LzNRYs5ZuXasZ5XhZRMZidEd7pEthYp0fNvHHwrZ522j5nOyQWRxeCpyAkf2jrFFavzYxJckI9DerLhdv3nTROBec4Z0YBDVX4sABxdO9SwPvC85n2aVZquDJz5y/7Wxe7gz9A9irLn+Pr21v2alrTdsLHg3cRUAKXmpWB+JLNPbJMUUM8H7jQycSHokeFaRyamdmXSuOxt/8hZwPfJsk8I6jg7O01OHiu7/VtM/VGuTQNBDZj+sA1mACraF5eIWmbKJRsBALPAETE54u52InHLL46aVKzJzZLtMX3a4oDERsZSBTFnO7oHo5ytBLRbxHuwQjGI82r0WfvBQro8ZMBB9kHK9N+1Rft1E2vVFObzfWtI1LYEzW91zDFJiuCRwGFarxVv+KKkUKFfM9g6vENWPjRk6mCgTsYwsLyvZEdI1eMb+/Brudjk9buyuK8PkHezMJMNhyzJheWF3T0QinOoMlwtGVac=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(4143699003)(6133799003)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bWZqcDhQQkJjWm9uSUxLZXdrM2NCNE9CWHU4bVhSSG9YS1R2VHcrRFBlQ2hU?=
 =?utf-8?B?Nk5mTHdpa1ExMzdDRXE5L2ZBZ2JuN0JobHpIc29BUGRzbmg2R1Vha2NWT3Ev?=
 =?utf-8?B?Z3FnRFI2dGpFV1ZFdkxNdSs4TzhiTFhCZ3VpV0s1bDBpNlJhVHZZY1F4TGh3?=
 =?utf-8?B?Mi9hTGRnZzMwdEpkMjJXTkNydVZDMXZaelI2VWlRdVdZdmhkYi9LU2FqZy9P?=
 =?utf-8?B?am9VYTYwQUZaUVhuQU1OLzh0Zm5vYkpvRnpGNFIzUWJ5SHdRSFRyMTk2UEMz?=
 =?utf-8?B?VFdpdjNUcWxvVTN5L1FQQStkTEgyVDJlYTFWMXkwWldVZVdjcCtheGYyYTBC?=
 =?utf-8?B?YTRUdE5lMG9SMC9oN0J6UmlLZXBkb3IzMnVrajFES0p3dkcxVGJmWGJ6RFZV?=
 =?utf-8?B?engrNUx6TTVkNjFGUXNVK3ZtVGtYWmFtTDdlejZPWm04cFlhZDlUMExEaTlv?=
 =?utf-8?B?a3BOcXdsZ1RCZHZLdlZmaFFLdy9QdlJ0RTU0NnRaSWJlb29vNC9jOG0veGRs?=
 =?utf-8?B?b0N0cWlzQ1FsdE1YT1BDUlZEWk84YlUzUkYzR3BLTklBMXF0bnA1UWJ1cGNk?=
 =?utf-8?B?RSt1OFFLcnZoelpucHNyVlhsVU9KcVdHWTdvYXpFSmhyUFhYb2Jqc2VhOS9x?=
 =?utf-8?B?cGwxL0krZDJMUlp6REhmRUF1UGlIa3BXekpKeGExVHcrY1BCbDhQVUJpUll4?=
 =?utf-8?B?SGFBNmdSWG4yVTE4NElDSzMwUW9wSHoyN3BuMzdhK2VOQjNrQzN6dWdvTWJU?=
 =?utf-8?B?YXhjbE56bWtzSnhzVXdES2tFVHg0N2E2Zk04MytQb2ZpcUUrRVFpSGgwRWwx?=
 =?utf-8?B?UURjODkwNXdnK3VkbFpjMi9tNFlMZ3lyTGFWai9zRG9DRUNxSGVsOWVwMjd2?=
 =?utf-8?B?MHlOMlNJclRWSDRPT3RJekRHNmpYY285U2U3Mm5UMmFEZ3d2OUpkajJRSnlz?=
 =?utf-8?B?eDhtbUVtNm5KTUxwV2ZnZkFFaTRQc250Mnp5YUVlcnVFRm9GT2g1TTdLTWdp?=
 =?utf-8?B?eVEwZWhXVG5hM3U5REZmWmYxdEkxSld2azNOUHpBZGJ1YVF3VUdMTUJrbXRL?=
 =?utf-8?B?WmxwNnltZWc0QU5TcGdyUGJRNEhQU1VETkVMS2JmQTVYcnlDdW84SW5peUpw?=
 =?utf-8?B?WVBzbnErQlVucThNdzcxd091RUcyZ0lTKzUvdXpVNE05NDB5d1IxdGV4d2N4?=
 =?utf-8?B?YnAwUDlZSjBkOUMxejkyK29BVU1aNUh5NkpVTmJIaHRtMXFERU01Y2svSTVT?=
 =?utf-8?B?aEhpMGpvVWRPaEpmWXJRQnQzWjZST1I2M0VYWXhvU1BGdVljQjRqN3dhYkZU?=
 =?utf-8?B?c3hPb1RCb2pucXZxNHZtZmRZUi92QUZ0V2hnWlFpRFNXTFc0aDRUeWZnNjJ4?=
 =?utf-8?B?bHdFcUVuZUM2SERmS0U1ekQrcG5mRkJoV1hVR25jc0xUZm5tQTU1TUdPTEJl?=
 =?utf-8?B?OStWeGR3ckJWbUs0SjAyZnpvbjljZENsUmN5VDhYQlJlMHJJMmJ6cnZCcjNR?=
 =?utf-8?B?c25FSUxEdytyT2t2WkcvZ0w2TXY2L3liQUNHWi9NU3VLb3VhQlg2T3Z6cnBk?=
 =?utf-8?B?NHFEUkYrUWRQNkhFZWtIL01yUWxjUm93OWdqK1pDWEYxQjlRNmV4MTJOblFT?=
 =?utf-8?B?dGhLTHRqNUwrQjI2emwwK00zQnhWcmpydURjaThEY0xPdkFXRFEvUTEwSFIw?=
 =?utf-8?B?cmVaUXpScHJDZEhvMmliTWJCZ2hHdk5aR3htSXF3SVNKdnZjcEE4YXd5UUhl?=
 =?utf-8?B?NmVvL0I0TXA4T0NxOUsyek8xcE5RODAwb3VtUjN2ZGpPK0Nob0lkK1lvcldr?=
 =?utf-8?B?aDdnWHNqeHp2K0YvVXczb1NDMGd6aEt6eGRpU0hKd1NIcVluUW56R3ZidGdP?=
 =?utf-8?B?YXJyL1VPbWQwbW5oWjlqY2xZaHJNaWRkdzYxYUd0cVFyWlZ4MlBxNThESUJw?=
 =?utf-8?B?eGtmckp2NDhJSjQ2dVppVFRJWllGeTVka0FKam94VWl1cW1yeFYzVVVXc2lm?=
 =?utf-8?B?bkJaVlpPMU92QVlJWTdoV2RUMFp0bmlrVmUzdGlqT0psUE9Sd3FJSitxdFYz?=
 =?utf-8?B?T3EyeG1hK1VOa3p5NG9oTW5idVhXUjNNSGFOcy8wTzd2RnhNa1lEeHlaaW1T?=
 =?utf-8?B?a29qTFA2YmJCYnRlVkliUU5Wa1FRTXBmTWJ4WTF2MWhPb0RCVUEvSU1CNDRE?=
 =?utf-8?B?RlJ4UnJVRW4yWk5uaENHYS9DQW91dkk1QUkwMGhlMU9SMElMWVBrb0dIdll0?=
 =?utf-8?B?SGtDcWt2aVpwalZMR1RVeHJMRjZ6c2hTOENFWDhXTXBvTDBlSVVTZzhEMnBY?=
 =?utf-8?Q?3KldlbWRWarOi66Ewe?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bfce6a4d-5834-4cfa-f41b-08df5d18f1db
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:09:42.9595 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a+Uthlfu4/tZpTILw7JD6lAaaHUKPCmhZzVZpYqh24eY/vVSlNxdqSbxyY0566td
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 15:24, Tvrtko Ursulin wrote:
> A few functions which use ttm_to_amdgpu_ttm_tt apparently support NULL
> input but only check it after calling ttm_to_amdgpu_ttm_tt to first
> convert to the amdgpu_ttm_tt object. This is fine, as it will currently
> not explode, because the member is the first element, but to make this
> safe against future changes lets check for NULL ttm first.
> 
> Alternatively a static assert that it is the first element is another
> option but this seemed more obvious.

Yeah that is what I think we should do instead.

Regards,
Christian.

> 
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Cc: Alex Deucher <alexander.deucher@amd.com>
> Cc: Christian König <christian.koenig@amd.com>
> Cc: Timur Kristóf <timur.kristof@gmail.com>
> Cc: Zakaria <zakaria.belkadi@inria.fr>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 27 ++++++++++---------------
>  1 file changed, 11 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> index 5093317961d1..fe2c8a8aab9b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -1374,15 +1374,13 @@ int amdgpu_ttm_tt_set_userptr(struct ttm_buffer_object *bo,
>   */
>  struct mm_struct *amdgpu_ttm_tt_get_usermm(struct ttm_tt *ttm)
>  {
> -	struct amdgpu_ttm_tt *gtt = ttm_to_amdgpu_ttm_tt(ttm);
> +	struct amdgpu_ttm_tt *gtt;
>  
> -	if (gtt == NULL)
> +	if (!ttm)
>  		return NULL;
>  
> -	if (gtt->usertask == NULL)
> -		return NULL;
> -
> -	return gtt->usertask->mm;
> +	gtt = ttm_to_amdgpu_ttm_tt(ttm);
> +	return gtt->usertask ? gtt->usertask->mm : NULL;
>  }
>  
>  /*
> @@ -1393,15 +1391,16 @@ struct mm_struct *amdgpu_ttm_tt_get_usermm(struct ttm_tt *ttm)
>  bool amdgpu_ttm_tt_affect_userptr(struct ttm_tt *ttm, unsigned long start,
>  				  unsigned long end, unsigned long *userptr)
>  {
> -	struct amdgpu_ttm_tt *gtt = ttm_to_amdgpu_ttm_tt(ttm);
> +	struct amdgpu_ttm_tt *gtt;
>  	unsigned long size;
>  
> -	if (gtt == NULL || !gtt->userptr)
> +	if (!amdgpu_ttm_tt_is_userptr(ttm))
>  		return false;
>  
>  	/* Return false if no part of the ttm_tt object lies within
>  	 * the range
>  	 */
> +	gtt = ttm_to_amdgpu_ttm_tt(ttm);
>  	size = (unsigned long)gtt->ttm.num_pages * PAGE_SIZE;
>  	if (gtt->userptr > end || gtt->userptr + size <= start)
>  		return false;
> @@ -1417,12 +1416,7 @@ bool amdgpu_ttm_tt_affect_userptr(struct ttm_tt *ttm, unsigned long start,
>   */
>  bool amdgpu_ttm_tt_is_userptr(struct ttm_tt *ttm)
>  {
> -	struct amdgpu_ttm_tt *gtt = ttm_to_amdgpu_ttm_tt(ttm);
> -
> -	if (gtt == NULL || !gtt->usertask)
> -		return false;
> -
> -	return true;
> +	return ttm && ttm_to_amdgpu_ttm_tt(ttm)->usertask;
>  }
>  #endif
>  
> @@ -1431,11 +1425,12 @@ bool amdgpu_ttm_tt_is_userptr(struct ttm_tt *ttm)
>   */
>  bool amdgpu_ttm_tt_is_readonly(struct ttm_tt *ttm)
>  {
> -	struct amdgpu_ttm_tt *gtt = ttm_to_amdgpu_ttm_tt(ttm);
> +	struct amdgpu_ttm_tt *gtt;
>  
> -	if (gtt == NULL)
> +	if (!ttm)
>  		return false;
>  
> +	gtt = ttm_to_amdgpu_ttm_tt(ttm);
>  	return !!(gtt->userflags & AMDGPU_GEM_USERPTR_READONLY);
>  }
>  


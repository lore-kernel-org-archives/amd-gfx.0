Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E640C606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 19:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Ev7nzzcs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAA1610E7A7;
	Wed, 23 Dec 2026 19:55:23 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBF3410E4D6;
 Wed, 23 Dec 2026 19:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:Message-ID:Subject:Cc:To
 :From:Date:MIME-Version:From:Reply-To;
 bh=2mRPx4H4SUAvzTxz89uhhYn6bjsYXbHb1cEKCXCrtJQ=; t=1798055716; x=2113415716; 
 b=Ev7nzzcsXYh5rVZuZqTWE3SYNxrtEx0+K94y0pi3fd2f/MisNunI6E6zqmaePBtOABXgkPw0nY9
 aDPKVIfybzQHJzIMzcRehnIb53ywCr+o4UmATkZetNIvKQrSm/i1eGR0tZ9nkxgJsJgcMLTBAB6Gi
 BLG25YJsRcMrYihMzqdoJBKpks637mKTn4YCuDbyX7M06seE15DVd5NZtB/hF5kAHwiXzt5+D2MFB
 JP5KBnfQQTBWT0a+vmjhmwY+8QyLzFmSkzL4IL26NothuuQlzJc3Ri8lqNyfBVjCD+/jsEDi8TFZo
 YqpS/Fuk1KxfyimafeQ8fAolG8qoeIUqjmSg==;
Received: from maestria.local.igalia.com ([192.168.10.14] helo=mail.igalia.com)
 by fanzine2.igalia.com with esmtps 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <mwen@igalia.com>) id 1xgSQP-00000009aZx-3wWo;
 Wed, 23 Dec 2026 20:55:01 +0100
Received: from webmail.service.igalia.com ([192.168.21.45])
 by mail.igalia.com with esmtp (Exim) id 1xgSQP-00000005Nqe-14yP;
 Wed, 23 Dec 2026 20:55:01 +0100
Received: from [127.0.0.1] (helo=webmail.igalia.com)
 by webmail.service.igalia.com with esmtp (Exim 4.98.2)
 (envelope-from <mwen@igalia.com>) id 1xgSQP-00000006CWX-0P18;
 Wed, 23 Dec 2026 20:55:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 18:55:01 -0100
From: Melissa Wen <mwen@igalia.com>
To: Gil Dekel <gildekel@google.com>
Cc: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, Uma Shankar
 <uma.shankar@intel.com>, Chaitanya Kumar Borah
 <chaitanya.kumar.borah@intel.com>, Sean Paul <sean@poorly.run>,
 airlied@gmail.com, simona@ffwll.ch, mripard@kernel.org, tzimmermann@suse.de,
 maarten.lankhorst@linux.intel.com, alexander.deucher@amd.com,
 alex.hung@amd.com, aurabindo.pillai@amd.com, christian.koenig@amd.com,
 harry.wentland@amd.com, sunpeng.li@amd.com, contact@emersion.fr,
 daniels@collabora.com, sebastian.wick@redhat.com, siqueira@igalia.com, Xaver
 Hugl <xaver.hugl@gmail.com>, Pekka Paalanen <pekka.paalanen@collabora.com>,
 Matthew Schwartz <matthew.schwartz@linux.dev>, kernel-dev@igalia.com, Rob
 Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 louis.chauvet@bootlin.com, John Harrison <John.Harrison@igalia.com>
Subject: Re: [PATCH v5 13/15] drm/amd/display: allow individual colorop changes
In-Reply-To: <20261204234238.2132948-1-gildekel@google.com>
References: <20261111160814.21326-1-mwen@igalia.com>
 <20261111160814.21326-14-mwen@igalia.com>
 <20261204234238.2132948-1-gildekel@google.com>
Message-ID: <6040872ed1de89ce457edb30cedd9899@igalia.com>
X-Sender: mwen@igalia.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Score: -48
X-Spam-Bar: ----
X-Rspamd-Score: -2.9
X-Rspamd-Action: no action
X-Rspamd-Bar: --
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04-12-2026 22:42, Gil Dekel wrote:
> Hi Melissa,
> 
> Caveat: I am not involved with AMD and have not compiled or tested this.
> I read through it because we hit the same committed-state fallback
> pattern on i915, so take these as inspection-only observations that
> might be worth double-checking.
> 
>> +	colorop_state = drm_atomic_get_new_colorop_state(state, colorop);
>>  	if (!colorop_state)
>> -		return -EINVAL;
>> +		colorop_state = colorop->state;
>>  
>>  	return __set_colorop_in_tf_1d_curve(dc_plane_state, colorop_state);
> 
> Every other refactored helper in this patch validates colorop->type and
> returns -EINVAL on mismatch, except __set_dm_plane_colorop_degamma(),
> which dropped its previous BIT(curve_1d_type) &
> amdgpu_dm_supported_degam_tfs check without adding an explicit
> `colorop->type != DRM_COLOROP_1D_CURVE` check.

__set_colorop_in_tf_1d_curve() already do these checks, so doing it here
again would be redundant.

> 
> Also, since this pattern appears nine times across 05/15 and 13/15 (and
> i915 and vkms need the exact same lookup), would it make sense to pull a
> shared lock-asserting drm_atomic_get_new_or_current_colorop_state()
> helper into this series?

Yes, common helper makes sense, but I'd prefer to handle it in a
follow-up series.

> 
>> +	drm_dbg(dev, "3x4 matrix colorop with ID: %d\n", colorop->base.id);
>> +	blob = colorop_state->data;
>> +	if (blob->length == sizeof(struct drm_color_ctm_3x4)) {
> 
> This relies on 08/15 rejecting NULL blobs in drm_atomic_check_only(). A
> defensive `if (!blob) return -EINVAL;` might be worth adding in case a
> direct KUnit caller invokes this without going through core atomic
> check.

Yes, sounds good. I'll add the blob check.

Thanks,

Melissa

> 
> Assisted-by: Gemini
> Assisted-by: Claude:claude-fable-5.2
> 
> Thanks,
> Gil

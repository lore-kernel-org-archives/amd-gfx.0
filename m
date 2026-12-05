Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A841B606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VpkrmycU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1415C10E29C;
	Mon,  7 Dec 2026 04:11:44 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 013C110ED74
 for <amd-gfx@lists.freedesktop.org>; Sat,  5 Dec 2026 18:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796494643;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=b46Nu2LpA+i4SN0yvmDZrPnLQRKkeD6BfmAr3UkHCF4=;
 b=VpkrmycUEoN4pPQib+0G1+EZGtfy36cmJzrHgG29mz+nRUT9w2+puVYh/JsosS8U5tq/w6
 Do1jAfWIOF7sFk+hi8zLx1mVWVEP5yLVux/3YbZYE31HsE/O2ScEZPh1JcfeDs5z6MGggr
 pLfp2hU412sJ/otDVWpRYNMqFrERIdE=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-593-eJr1IYbSM8W53RaiaHyHsA-1; Sat,
 5 Dec 2026 18:17:17 +0000
X-MC-Unique: eJr1IYbSM8W53RaiaHyHsA-1
X-Mimecast-MFC-AGG-ID: eJr1IYbSM8W53RaiaHyHsA_1796494633
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1D8D6180055B; Sat,  5 Dec 2026 18:17:11 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP
 id 271DDC1A; Sat,  5 Dec 2026 18:17:01 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
 oleg@redhat.com; Sat,  5 Dec 2026 19:17:10 +0100 (CET)
Date: Sat, 5 Dec 2026 19:17:00 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>
Cc: Nickolai Zeldovich <nickolai@csail.mit.edu>, brauner@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
 Felix Kuehling <felix.kuehling@amd.com>,
 amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org,
 peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
 viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
 eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
 martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev,
 sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] change next_thread() to use list_next_entry_circular()
Message-ID: <axRVHMxacbVWuY86@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <axQ02FJTsnV-P6jA@redhat.com> <1796489438.1.353697.0@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <1796489438.1.353697.0@kernel.org>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: -LR7jhtH_rk6F0K-Q2nV1dqe4nXvr3L1eq6E1yRSLzw_1796494633
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mailman-Approved-At: Mon, 07 Dec 2026 04:11:42 +0000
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/05, Chris Mason wrote:
>
> On Sat, Dec 5, 2026, at 10:59 AM, Oleg Nesterov wrote:
> > TODO: we actually need an list_next_entry_circular_rcu() which we
> > don't have yet.
>
> It looks like we don't need it if check_unsafe_exec() uses for_each_thread(),
> like in patch 2 of my series.  With your change, everything else that calls
> next_thread() holds siglock or tasklist_lock.

Yes (although I need to recheck just in case).

But OTOH, if we add a simpler _rcu variant we don't need to change
check_unsafe_exec() ;)

And in general this makes more sense to me, this way
for_other_threads/next_thread/while_each_thread can have other
rcu-protected users.

Oleg.


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242153;
	b=syqFprPmUSFe33P9mbay6+haECUc4i+0A2XP130/4+6Ps0myr7bEVe/MsX4Nl0EZKGxd
	 SrLiKUSfdH5cNm5kFk90S0SY328p6tK67GP8qBxiHs/AiFu6wbXWtvo8SFN/XzGdLtjJ6
	 JgePvZpaFK+JPFpdIhcIh8Ktg6mLJpDzl2qjM08IBqkoFJNk1v4P6iv7WR47KBtyr290c
	 lITDMRaTGK16SzpjygXHk6L+AmTNIdVBK6ijWJ39n/G2GDnrKVT8ZtdKe2MnGKRdsZBUC
	 NCaAOHLt6yWxeqeC/XptMTCcSGqP0DygF8f+DLolccJnVWuY+4mRRl+1L2EfEf8KTQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242153;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=aDT8+YfPQdzAnA6XUNO2bpo9LPASZK3f9fF18ztF8z0=;
	b=eEd/fmnkoONiMELqTMEPbrBFQMgcvraDFrpbBQVMAWLgMokLZGxf20gePU1Y5PlzYNSl
	 DjbIzk5ettmb3/6KQxVN/yJvfhiMJe6z2UR8xc2r4mcgVQWpg9vbvfUMhz98ruizqv3AB
	 o72hpXyBH4iu2m5r6uaj/yMrs4Lt2Zu7afvm85Xv8b2ayusgvZse7gu3P6kyTxlzuEZT0
	 5ouRsk1oDqMiI2YBMMb6cgLuUeK9SoAdouVpmLmW7vyN/8p722cEJdtAlYslmd55LxsYq
	 Db76m5365p1BjX4LisCKJd264YFglYhbvmOwl6Qb8JqewQsjDIy0eqxTp2yKkai0m1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FHAVwijN;
	arc=none smtp.remote-ip=91.218.175.179
Received: from mta0.migadu.com (out-179.mta0.migadu.com [91.218.175.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBBE606A31D
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 09:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DBBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FHAVwijN
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=7aidt6LmjNAFuVFQ8EyN5lCgvlf7GZN04F/y3/mLm5M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797242150; v=1; x=1797846950;
 b=FHAVwijNokCqLs5BsNmMsgOk8CSVqN3SIz25YnFd7Hwbrl5qUXnWi+BZop/zCT88zqXo4BEe
 vOLhw6bz0Jn11vwHSG2R5vSonWk9byGapeDVPt0cVYGS0yR5FUzesQHcCUjWonBcIR42EQIx0Py
 E1KDgX6dqDsLYkcr3iow8KjE=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 1b2da11e5285cb1e;
	Mon, 14 Dec 2026 09:55:50 +0000
X-Mizu-Trace-ID: 1b2da11e5285cb1e
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso10343e87.0
        for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 01:55:46 -0800 (PST)
X-Gm-Message-State: AB4q+uG66aL8rG3AncSdgIiNTLppfCSWHK053uBBuUXC/06yNbNk+piE
	GSfqgIGHpTfItMImHOHCcQKW+g9EzyDHruolIwVL0v4EcDT0kXlw+pCB+LiC0vPX8x6t7zefuuk
	YCex7davnsdEywUDOxqd6dQ/Lm/Wirc/MUKt3C9Lr
X-Received: by 2002:a05:6512:1048:b0:5c3:a525:759 with SMTP id
 2adb3069b0e04-5c513301abfmr128384e87.31.1797242145587; Mon, 14 Dec 2026
 01:55:45 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214093625.3652669-1-fuad.tabba@linux.dev>
 <20261214093625.3652669-3-fuad.tabba@linux.dev> <sashiko-outbox-268211@kernel.org>
In-Reply-To: <sashiko-outbox-268211@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 09:55:09 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxWHezpL258xH1GeftEnsg5P_1e2LvbbehOMxwPGB0N4g@mail.gmail.com>
X-Gm-Features: Aa3M54rNY9fg0_IkRw5-Am3W__QmboeiJ5Vl7tcArra8t2LlIWkLtX-CFjxOLOg
Message-ID: <CA+EHjTxWHezpL258xH1GeftEnsg5P_1e2LvbbehOMxwPGB0N4g@mail.gmail.com>
Subject: Re: [PATCH v4 02/18] KVM: selftests: Allow arm64 tests to create
 protected VMs
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:48, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: selftests: signed %d format for u32 shape.type in
>   __vm_create()
[...]
> [Severity: Low]
> Should __vm_create() also update its pr_debug() format specifier for
> shape.type?  Now that arm64 tests can pass KVM_VM_TYPE_ARM_PROTECTED
> (1UL << 31) in the u32 shape.type field, it reaches:
>
> tools/testing/selftests/kvm/lib/kvm_util.c:__vm_create() {
>         ...
>         pr_debug("%s: mode='%s' type='%d', pages='%ld'\n", __func__,
>                  vm_guest_mode_string(shape.mode), shape.type, nr_pages);
>         ...
> }

No, that's an existing debug print, and it's compiled out unless DEBUG
is defined.

Cheers,
/fuad

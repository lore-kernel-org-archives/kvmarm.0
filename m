Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897820;
	b=5Q5t/wa0mqy+0Fj5LRdA+oCIwKUB2kMvlJANF8zn20UDcmozLshw1FilEFn68B3FKR+g
	 A5c43W9MtvYZ1sBjCC6DbeG0G86/TJq/OcJFayHOJd98UaJRLgul6DdKCNxo7if5l3Fxr
	 wBAnf/H19SetI2w0WtbKdVWWCYXmI/zydguus0Dtyy9+MVJwSMB2ZDQgO036x6d7c4l4k
	 0rgd8WENvnM/6mBFVh4rTjafAio00pBgOT6vwr5dkUWKKX0qNsuJ5NqvKUioTlQ8LVBfv
	 Q3mZZZxAoQ2c82pkPjBZJcip0smmvaTEnh6RcSYfchTKB/2WNgnZMeWpke6zkbKwSmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897820;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=FPnYrYNXWD7zqkoJrNniNxoY9c5MjClCJI3FLbzTvEE=;
	b=UX+lP6LnDIf3RsTQFOdBZYLEIiLKbeNA/fyBWdWQ5G8m+C45p+5uz13CUjUf1vIGREPT
	 BmA6t4B+4oLCxI9a6GHI6YgYd2aqu4/K/PGCQLCbPl9GssTsYeUAm4/1uZh22Rm817W6W
	 B61a0khkPe4/seDSJgcaiq6cBqfBWZNhDV1YmCIffCn49OoCJAGLuX5yF+KO+AeO40esI
	 r5AaZS2asdhBzrpdbePST9CvA8CYfeOtgr6varPybbxqPYhCnhGdBxtU/6OwUfo9FB3DM
	 t7sPIYg7oMbhj70cPiKhJsdCJvD5u5GnImdL2dgRXPnz2kYCGkMVdOvkZAdeHcly89w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QiZx0Qmb;
	arc=none smtp.remote-ip=91.218.175.11
Received: from mta0.migadu.com (out-11.mta0.migadu.com [91.218.175.11])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E669606A685
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 10:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E669606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QiZx0Qmb
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=FPnYrYNXWD7zqkoJrNniNxoY9c5MjClCJI3FLbzTvEE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796897817; v=1; x=1797502617;
 b=QiZx0Qmbwc9pxdRVOjWDuxRZyBafYKwtSsQxHdT9/JtfkPqnTnK5nNqWIEQkjLB24v48BaBJ
 d0guqqupg01c8p/8m33N8+KGt/25RR+Te6FbEwG/TwUCBLXdJgnMQJuNv200Xkaz6WoH9qc/4Df
 cUjqQhs3k1rNKcVfsOfb2Xv4=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id a8720255bd2c8060;
	Thu, 10 Dec 2026 10:16:57 +0000
X-Mizu-Trace-ID: a8720255bd2c8060
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso5380e87.1
        for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 02:16:57 -0800 (PST)
X-Gm-Message-State: AB4q+uG5tqN4T94O/DFWmmziodLIhx5mPLlghUBDAD4m0fSd61fpCDjW
	m1w/MWbwOMR/viwBPT3AkD67HqmQjNOrqJ4PjXWxWrEP2JBTJgE09AoaH5kgahhLgKpy354QiPX
	cZ9jIyPVf34fajsTQ6IlSUotUdDPai4sM4XMOdIST
X-Received: by 2002:a05:6512:2313:b0:5c3:9bc3:cd29 with SMTP id
 2adb3069b0e04-5c472a4318bmr81912e87.6.1796897816356; Thu, 10 Dec 2026
 02:16:56 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-10-fuad.tabba@linux.dev> <sashiko-outbox-260584@kernel.org>
In-Reply-To: <sashiko-outbox-260584@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 10:16:20 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzEgZFRFd=M7JQxncLAJRBHTMByz+e2yS8o0V4aGq+x8A@mail.gmail.com>
X-Gm-Features: Aa3M54rosr5JNanv71R4irhYiIxC4fqJvNXNqOJ0RWesORaeaKdRIN1BE3wprDc
Message-ID: <CA+EHjTzEgZFRFd=M7JQxncLAJRBHTMByz+e2yS8o0V4aGq+x8A@mail.gmail.com>
Subject: Re: [PATCH v3 09/18] KVM: arm64: selftests: Add pkvm_mem_share
 hypercall test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:54, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Medium]
> Can PRESSURE_GPA exceed the VM's IPA space on 36-bit IPA hosts?

Right, the memslot needs a 40-bit IPA.

[...]
> [Severity: Low]
> Should hugetlb_free_pages() subtract HugePages_Rsvd from HugePages_Free?

Yes, HugePages_Free counts the reserved pages too.

[...]
> [Severity: Low]
> Will GPA_BASE fail hugepage alignment when the default hugepage size exceeds
> 1 GiB?

Yes, it would.

Cheers,
/fuad

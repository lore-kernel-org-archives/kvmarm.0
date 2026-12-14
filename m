Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242465;
	b=3mlOdEM3VGC2Maf4U1gvywFGNZkxWUt77ctoYnMw2FagQDvqdHuJpHVVzFvbsk6msnjE
	 /tqtN+dlJ1N3RWix0IZKaYL9NzM27riYzH73OzDB373XGw1Adc9TgxDFWljJyeDDCk3Wh
	 vcOI85Mr5DA3AS4aaGZGfmZqDjSHl7A6Ztdak4QSx2h3WMQ82sAxDug+SnRel5arTrWtp
	 qURzvzz5EpY8qItuwPySqQP5/JO4l1y63t3uVsmDSpaSaIJT9z4gEFUhTVUPsYita5hHc
	 XDc6QWjyzvKXipzAs5yPwyzuOal0yGYKXxOTm/hUJy8D02LYBqO1LuzlkkNOaBqTWxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242465;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3leof/a+DCE76ov8D5g3qj9Cd5S9iLO+hl3m/sFmhww=;
	b=p4nNnlXWzDy/FKGt2a1iDPPkdKDihhuB30U6PsEYL78C+tnorBrx2DEpXfYSI7QHIuLT
	 oDOu74mTjCQAOqCJBIim5uBCOwzHisITCk9bpP+0d5adW7CXdgjSmj3WW/kI7DQHEbF8T
	 WCc69q4A7Eb8fW5gy3fH92TSQP0f0dKqIKbmnFzpsyZauNCDrETvY0XyScIw4Ta6XVYW5
	 Mat3s8fpJj7bfkX+noIDN7M1nt3hFAiO/qKDxOuKDtcOghaKY91UelLoIWiMZE8O8zXJ3
	 m/D039RQGe5r08UM2Qyubmq50bOTW9h+TEzrojcOSyj6IH5Y40qeTCwiKda0xWUnUHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=udpa2oWG;
	arc=none smtp.remote-ip=91.218.175.42
Received: from mta0.migadu.com (out-42.mta0.migadu.com [91.218.175.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A38606A33B
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 10:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A38606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=udpa2oWG
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=BarGHwLxxxqkLTdhvXu4xteJFzwGQ3044ABFlK8tkIU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797242462; v=1; x=1797847262;
 b=udpa2oWGAK5ZNpOVb1e+qwiBvmWrj++D/EWOuMpkUjfaBby+u6ioJfTyqHUD3wBGwMaKzbLk
 rcxzwT4RD6uGCf6elfJXraa+ZHnx/GTT/4kE+b3UYRSxH/9yskUmQB7EHQFB/oCKumicYpspXDt
 /IK2lVnwqT9lADjaelxNdV3s=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 8293d2be1fb3c78a;
	Mon, 14 Dec 2026 10:00:49 +0000
X-Mizu-Trace-ID: 8293d2be1fb3c78a
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c35549daeaso10087e87.0
        for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 02:00:49 -0800 (PST)
X-Gm-Message-State: AB4q+uEsfR+wAxPcWlx7qoKBHMZGZkpfwjW8ZZY7i/8FBgnPED7cHodo
	5mgcMIfaeVz1GFzdCjuE1Rk0h2NiD9zWZxmlO58xi7VqxJdKD+JIBr93a/IzlNhsPoGUyjANJii
	ILE18p1N+99lDDcs1O94SxqO6nCLg3G+6iDAmR0T/
X-Received: by 2002:a05:6512:31ce:b0:5c3:8561:de42 with SMTP id
 2adb3069b0e04-5c513379733mr117429e87.26.1797242448777; Mon, 14 Dec 2026
 02:00:48 -0800 (PST)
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
 <20261214093625.3652669-15-fuad.tabba@linux.dev> <sashiko-outbox-268238@kernel.org>
In-Reply-To: <sashiko-outbox-268238@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 10:00:12 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzaONr1WNAYWA7cuZ+vL0+shu0LS26UJzLfKHz=Ay5cXQ@mail.gmail.com>
X-Gm-Features: Aa3M54rG8wn6-ZQmTNXVm_AfIVl7wFbYXgy4moPdeYtTJr9qHQx6309S9jMOwf0
Message-ID: <CA+EHjTzaONr1WNAYWA7cuZ+vL0+shu0LS26UJzLfKHz=Ay5cXQ@mail.gmail.com>
Subject: Re: [PATCH v4 14/18] KVM: arm64: selftests: Add pkvm_isolation
 host-access test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:54, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: selftests: double munmap of DATA_MEMSLOT in
>   host_munmap()
[...]
> [Severity: Low]
> Does this cause a double munmap() of DATA_MEMSLOT during teardown?
>
> vm_create_with_data() registers DATA_MEMSLOT with
> vm_userspace_mem_region_add(), so kvm_vm_free() -> __vm_mem_region_delete()
> calls kvm_munmap(region->mmap_start, region->mmap_size) after host_munmap()
> has already unmapped it.
>
> If an intervening allocation (such as in pkvm_host_locked_vm()) reuses that
> address range before kvm_vm_free(), the second munmap() silently unmaps
> that live mapping.
>
> Also, when vm->page_size exceeds MIN_PAGE_SIZE, DATA_SIZE is smaller than
> region->mmap_size (DATA_PAGES * vm->page_size), so host_munmap() only
> partially unmaps the backing region.

The second munmap() is on an unmapped range and returns 0. The test
doesn't map anything between the two, and DATA_SIZE covers the pages
that the guest wrote.

/fuad

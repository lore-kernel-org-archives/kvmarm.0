Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808273;
	b=sSaUe4lzfLyTNF4klCuYhsgvDt4sqaPFj4lKlIcbFYODGUlmGkuiU3uFVLn9HPi4jiVI
	 Uncnr0NCYf9Pvbz+P2l4A6hbd+JLiJSgowNvy4f6RmyHo3p1Wc8YI8Gbo9e3H40RqecQg
	 556wPnDVu4/sJC15GQrLO7Y+/g8jbv1GPPMDX5UhZ8tdBBoS121hL5IwsZsV51qejxCDi
	 Q4lL55Tz5bMuqAZUl6DN6CD6tIO91RQvyPlej/kYqX4HW1+tBWwJXz+/zW+HXUYPG8fsP
	 jlQRQNW/m7PD0TZqzuI23yWHZnAhL34ZHM5GCJ6ufSOYBr9TuzL7UNNW2bqLygIZypg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808273;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=30RFVa2tRepf2rUbdEiY71JZG5tWDhHD5ws5fU+4vLo=;
	b=Cs9dy5uAzEW7ws2qNg2c0yDxSs9Iqg88Nv8n7TcU3XSGfMAiT3qFb2Gw5nceieQZKKzH
	 wMEx7TtGuHCUPL+OreynX/0prP19MFJxMYHPmTLqPo2jYW66At3U1TqzhU7x7fT1YmnH3
	 u0fuDfDnGwjXF9ehvq+jfBNaZGG9nlP1wnJoLOF6PDFqVwa/v9oL6c3Q/gD+PBFbJYcf+
	 KPPrpakUmvP3UaCgZRx1Q4B59RDyiRCfnT8ZHZ2N4SEBzYjydd3LGloPPHxFI5xrSSPtb
	 gWdoFfqiCIPGUYRqKpevJiV1uOnD9xi20e3jLr1M4hNGiQPAKDbsSDwwZD147YKGp0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=m89TSIa9;
	arc=none smtp.remote-ip=91.218.175.162
Received: from mta0.migadu.com (out-162.mta0.migadu.com [91.218.175.162])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B58606A32D
	for <kvmarm@lists.linux.dev>; Wed,  9 Dec 2026 09:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B58606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=m89TSIa9
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=xiCtEimGYmYWfMVTA9dr4nZlKkmFYaR/7sd5JpruOkg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808271; v=1; x=1797413071;
 b=m89TSIa9bo1rGsCBRK7XOFNrHkcD0zaqzvqyBT6V+Sz6IorP0MPkkGOUpcXJeB0JDEHq7iDY
 0pCBkgsCUFadht/fQgkxfP5PnYNyvfrwn5l/blpUbxscGYs7X18MrkocHsE5yJaO7gxzNmr3dl0
 ASM7El5TDSGvjZve9ZZXDCIs=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 0f6ce0f7752a0762;
	Wed, 09 Dec 2026 09:24:31 +0000
X-Mizu-Trace-ID: 0f6ce0f7752a0762
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: sashiko-bot@kernel.org
Cc: kvmarm@lists.linux.dev,
	Oliver Upton <oupton@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest page on -ENOMEM
Date: Wed,  9 Dec 2026 09:24:30 +0000
Message-ID: <20261209092430.1016954-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-258336@kernel.org>
References: <20261209082612.248647-1-fuad.tabba@linux.dev> <sashiko-outbox-258336@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 09 Dec 2026 09:06:12 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] KVM: arm64: unkillable mmap_write_lock() across
>   pin_user_pages() retry

The retry only runs after a pin has failed, and
protected_pkvm_mem_abort() already takes the mmap write lock on every
fault, in account_locked_vm(), which isn't killable either. The OOM
reaper uses a trylock, attempted ten times over one second, so this
write lock delays it like any other. The per-VM rw_semaphore suggested
here is the alternative in the note under the patch.

> - [Medium] KVM: arm64: protected_pkvm_mem_abort() retry misses
>   non-mmap_lock folio refs

That's intended. The retry only keeps the VM's other vCPUs out of
pin_user_pages(), and a reference held by anything else fails KVM_RUN
as it does without the patch.

Cheers,
/fuad

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860448;
	b=iOOUpBR3ywYBRYABBwFbTxNi2Kp6Zdfjhz7FZKe+cPy/lpR/tX4GiVF502dERw9RxBuu
	 X7Gq9+KoMR6T8Oji9J/hAFq814y974Fu7AgPlfzWm9RKYD0QlcrNU69ssYciHkXEtLqiR
	 0gFqNSEd+rzZe+Cbe05wDqI27FlgANG0zwikJkQuwjc9GSSKBgOf1G9hjcWlHmnp/a3GI
	 wczpVY2S5YvfRpOKCil1IrfZcluRLOqzpgooF3UdAvuzJnaxOoplp6lCu3rjCKRggnsxM
	 Ufoy6XkfbrInw/14IILmUAMF8YPdXIUQMnJSwYxDhmzL1OB7htsF29Ra7aBRvjE6dvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dg3YIZfQntxVgGuQXsuZLHqfHgqY6y9PQD+uT3NAUlc=;
	b=5iTxtocpJeELDyecS4TYKIQYxmVW4Q9V9rjd5goHnqLP+0qLvkZcUtwCjkIPWhiBLHkf
	 Y0R40tK9r2TBKyO0KfkhwJDptjZA4adkZnuOXHzJN/189T8Ah7BmZb1vhxRZaLbZepnck
	 iR6rBsVXtxnkkkAon2OllFuLozZ7djLu58in0POvkMl1eGU5MW4982RvkVKeeNjRD0bKy
	 AqsDvjq/5brpHyu/T2+6gWPTb5Z+itjQJvaFP86WjSt/53ircrLUVinRPqaM70KAfjoxN
	 GCXALq43OSD6G0ppU26oKTOm3oXy8U8yaMJZxNnTcz6+KpXjH0MFxbiTZ+BIGgcljLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AMAF17LO;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B47E1606A31D
	for <kvmarm@lists.linux.dev>; Wed,  9 Dec 2026 23:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B47E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AMAF17LO
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4f8281066c4so1680616b6e.2
        for <kvmarm@lists.linux.dev>; Wed, 09 Dec 2026 15:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796860447; x=1797465247; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dg3YIZfQntxVgGuQXsuZLHqfHgqY6y9PQD+uT3NAUlc=;
        b=AMAF17LOvOkE6usR833F5pDSc+69EvDNuy9wlokGUyICg2SNemXypvAaJwfs+UewX7
         HS4Pz68sr937QAusajqzftjxF+vYMoxDCtFMP32Om2p5MzNNlYoRAHyE0BOiIrgitxUJ
         pKmJ2e+qB4oK3v/FcHTsBvT2BQGvvzhP946li8rTGPG3TC/0XRX4GKdDN1YUfuF+g8ZQ
         DOiU8RronJ8km6mJHIMIRL+DS8MnuDa2FicrUisjOcyAQnEa9tHWRnZ7Fo3j121+KAKf
         lyvNaw7eS/a1tCYxvyWUJWTcyOZa5q0kkzoxnUbVT8XvyUHNvBFfQVtpStNZ9N5pCNjT
         rW8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796860447; x=1797465247;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dg3YIZfQntxVgGuQXsuZLHqfHgqY6y9PQD+uT3NAUlc=;
        b=v8MYGcDne4dwMTeyvCEtg5UCL7awT6BEeOTW2Yd+Zomw0pMRX6qDv9ysPGmc9IcDet
         01UFhTB3qG2FiPXoNN23IM7elSKckIBRkdL4IdPz4QQbPdH9kvcTZdJfJfQRjzPUtkhs
         6xZSv9sbX29/v1NAnXUNJCuLbQtcrmH1sJgygzGSWwOaMKST1FiCU6aRpFlIfnOwHYZH
         YxlR2VBfLG/+Fiz8beLMUHx++PQ0N/emXctbi2bpRflGAxKriApsLRaa+rBhUPmkJj67
         h1pVWhtB0lyuo0GoHhb7ssWEa/4CZjopIn3esNdCqv2wcNFCFOX3Y2A0CglT81G1FJOa
         hW7g==
X-Forwarded-Encrypted: i=1; AL+hErEq7FEJC4Z2oa4uSWhTk+XzsbDg0Tt6aomtAYV75/7ydhOSAkra/O3hYXEZO5I2Gc6K1TYzmlM=@lists.linux.dev
X-Gm-Message-State: APuU4Z93qLmmvOJMAYt7y1KsNwuUIr0KCaT70BisfOD4YAVhdDqwIRnv
	Ysibqmba0CbF7sVLA5h7+Px3zdypknmm7drK549SjXfHqkKqr5t8XNwDgCfNbue5Iv5794eitjH
	HhekPhhP4HghUPd7FyWTjAXF3hQ==
X-Received: from jatu9.prod.google.com ([2002:a05:6638:25c9:b0:624:43ed:bcfc])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1a02:b0:4d6:93c3:3e8e with SMTP id 5614622812f47-57f93f94ca7mr3765718b6e.65.1796860446454;
 Wed, 09 Dec 2026 15:54:06 -0800 (PST)
Date: Wed,  9 Dec 2026 23:54:05 +0000
In-Reply-To: <sashiko-outbox-257661@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208230353.1005512-1-coltonlewis@google.com>
 <20261208230353.1005512-2-coltonlewis@google.com> <sashiko-outbox-257661@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209235405.2235751-1-coltonlewis@google.com>
Subject: Re: [PATCH v4 1/2] KVM: arm64: nv: Remove unmapped guest stage-2
 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: Colton Lewis <coltonlewis@google.com>, Wei-Lin Chang <weilin.chang@arm.com>, kvmarm@lists.linux.dev, 
	kvm@vger.kernel.org, Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 11:27:31PM +0000, sashiko-bot@kernel.org wrote:
> - [Critical] KVM: arm64: guest_s2_mapping_unmapped() drops entry despite
>   skipped TLBI

Commit 8980b5ce5824 ("KVM: arm64: nv: Upgrade sub-page TTL hint to
maximum size") on kvmarm/fixes already ensures compute_tlb_inval_range()
never returns a size smaller than PAGE_SIZE. I will rebase v5 onto
kvmarm/fixes so this prerequisite is explicit.

> - [Low] KVM: arm64: question on sub-block deferred TLBI before tracking
>   removal

Per ARM DDI 0487 R_TVTYQ, a TTL=0 stage-2 TLBI covering any sub-range
of a cleared block mapping must invalidate all TLB entries derived from
that block, so no entries outside [addr, addr + size) can survive once
size >= PAGE_SIZE.

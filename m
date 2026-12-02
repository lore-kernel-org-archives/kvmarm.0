Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207228;
	b=XHw4S8NuSmeo3cCODiE4wqgWS/FxnbOyMg077+3JmxQPUxWs1jV7/JrwPGqI1XCGgmFM
	 y/hC+yKX4MC8uBXKaC82qKdcxRSxYSqjWHYFt2qkAQooYX+M4nl62YaRMJsrK2RiZVwL3
	 60v7j41PxVWV930ehIbuPDV5899FZZKG+sC7ohQ+CKz749gjZbIEk54oaTtBun0yZhgs3
	 LTkFlOqe4Sv6X426TmEjTbzkY2KRTxKMsYFVLk8H96SWvfmknT3MjYRXsPiziTgVoQOoK
	 8gABhckgO2D4oWq02uni/C64LYca0511spoBiFn2LcOoXAGor4eLvTYe7sIrItSIttQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1vMhtGiw+TxmnqQD0QSOVwQsnir6GqVtBkRr1uuAcDc=;
	b=U5M0fhnPlA1l1lJ9GAZPcbPDVExWjgui1Oy9IJjxgXXYzlH6moistzeA0U7XY1yibQgy
	 +RuEsyFZmb4FI6qTNkAq/f3rLzPrpFOMfKf5xA3Fy4X736VxjUmMJVEm/yIbyYofg0R/G
	 8HXZrFlXaoxH6q9aM6uWS0RfLQLAzTUpD5t8JARbJc+EIRtJYPButk7wiuGh/BkDX7yXm
	 GEx+NQaEPFgaO32SVOx0G5EaDifPOYPfZaEQPanY4ChSM21m6xFbkKzAGab1RBh/6KkmV
	 HGYnJVpOKosl/9uJDUn5aUV/BSpHapPVklU/OK1/MA5dCvSoNRnu2O/jbRDoyOJv+wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kPgxXab4;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8DB606A335
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 10:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB8DB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kPgxXab4
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so162113575e9.1
        for <kvmarm@lists.linux.dev>; Wed, 02 Dec 2026 02:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796207226; x=1796812026; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1vMhtGiw+TxmnqQD0QSOVwQsnir6GqVtBkRr1uuAcDc=;
        b=kPgxXab48wICrMUkua/WDvm+YVqCzoZrLIBSQyk5Z4Dh4G2r6fpxd/OawThKQsl3fU
         Ww5mI0nvPn6ee3ZcMCQweDItviYtkgD/h4r24GZxx61uKvBZOkfwKZN00tZhLtjW/rYv
         HbncnfttkWpufNUxqrn9JWb23AQJfXKBNrQHOsOr59G8wBf+Fm7q1nSDi2oekBkSEaiG
         1eCpxI1eXDHatcqM3A7ZdjNHrK50Nz6m8hmJJGrb2DRHAcSLwpIdFb/8/hdiemO8rNVI
         JpS9jmPYALsD9Fj3t4DNFFpKN9BFGRqpM6KSIgOSuIjTdmyUci0QNAnL0aCpRWHOLxbi
         rqiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207226; x=1796812026;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1vMhtGiw+TxmnqQD0QSOVwQsnir6GqVtBkRr1uuAcDc=;
        b=O1lOHf7hYC9Z2VxGkJIyj23sOTiSmRs7Le2UIBaFKANCJWykCEVWFTAIn5rBFFpYCg
         AQ21OqPehfRO8uELOh6FSILYMYlEKxC8OjXkgJ9V6MNCqCfiIK5G59vmPLMnvIbYHeLa
         cfi/kqqNCWIOsogeMxvpsX/OWCf0sVno33gLo/c5Rbr6JqG0cyj4iJteksDS1g9gjBiv
         jGisEYXXIF3H3KUsZsEyShB1DAP7o9ZBxv0UdR40fNyiVSS3qq1kf2aYu5WDj2IlSZHE
         MaBX7IA4Cl0h4dhVN2sqTr2d1mlNWN5mppYUm4MpaBieQwdSyfTFAGueMVUSCAxGFu0/
         gILA==
X-Forwarded-Encrypted: i=1; AL+hErEHD709Ewj1xEdeWS6kYPllMyipPEwOp0BhuQTCVb+qxobD8wx7t+bx/ztWnjQAzNuftKJZmz0=@lists.linux.dev
X-Gm-Message-State: APuU4Z/igMHjqCHpzmFyEhP4cPn4R4+UQcJ3Kv3ZIkTK6B/IpAY2Sdar
	jmvSHs5Exj8Fs88W5VipmF/mYnHfDNiEJhjaT2Ap27fqTfxUKzKW1h1vznMZ5kLbJA==
X-Gm-Gg: AZFdTZf2DpyfcUgrEnZcPkK8oP49lJwIS+iPZ711Ox8csHD8IRIub+xqTIKs+H787c8
	CoerC7DzLW99IhgFFvPC1mHZGGNkDwibz/EoXJ2X/LUJQ86DsiEpu3pYvzFh+wrN3lIV46UDkYB
	hZved1UxozPc+asHVO2ejZ9/a4Z95+4b7bGiQ10DR6dYeXjwkVUCHTeqkyJD0/Do/jk9nU+mdKH
	yguRdiTebgmLVGDXPtisSa/HNxGmJuu7hN0J9brBwc0z1eLfBzfmAoEkSE//rn4cWezR6wpQ3Sj
	SpIZgM+wLpDcjd+1AktY84mb9wZvQxZDe5eB+212jrXjqEmg11kvmOuhwwdVqikPGFn/qKQPgOK
	rn4VamTHoDhYxcr8H41EyZ3V/HLBcBbVq9DeOL7/sx2XZ90AyHWvax/WYhSMJfyWH7Kz8toTVER
	MlZ1ZiPFpla0n2yUuqlkhDDBNzByE2IybJWJYuhKx7aqdxksboY2RYEI1WyTG+NQFPPlNy/jbCY
	wclasEGZfoIzo4P+dlHtBLrDcofI13BURP9QXamZijbHNNvK2MSq955dHTlV2tXVdci2htueC2W
	az4YMs80lGfbICE74lOFCRz/4wfZAozvjkm/fO2MkLNED1DZkfNFOQbIXcHGPMkf8W7QpmNGsT8
	NTNvKv0kApy96Gy5T3RFK
X-Received: by 2002:a05:600c:4585:b0:4a1:c6f5:2450 with SMTP id 5b1f17b1804b1-4bb8881b8e4mr816292445e9.17.1796207225798;
        Wed, 02 Dec 2026 02:27:05 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm2007063915e9.4.2026.12.02.02.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:27:05 -0800 (PST)
Date: Wed, 2 Dec 2026 10:26:57 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com,
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com,
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com,
	qperret@google.com, weilin.chang@arm.com
Subject: Re: [PATCH v5 25/25] KVM: arm64: Stage-2 huge mappings for protected
 VMs
Message-ID: <aw_ycT5_r5CFcASQ@google.com>
References: <20261130155710.2371874-1-vdonnefort@google.com>
 <20261130155710.2371874-26-vdonnefort@google.com>
 <CA+EHjTwnn+KoZ71UO9ZVRDfNyB8G+2AHupUSRK=kj6YOhJTqXQ@mail.gmail.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CA+EHjTwnn+KoZ71UO9ZVRDfNyB8G+2AHupUSRK=kj6YOhJTqXQ@mail.gmail.com>

On Mon, Nov 30, 2026 at 09:01:00PM +0000, Fuad Tabba wrote:
> Hi Vincent,
> 
> On Mon, 30 Nov 2026 15:57:09 +0000, Vincent Donnefort
> <vdonnefort@google.com> wrote:
> [...]
> > diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> [...]
> > +static int protected_pkvm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
> > +{
> [...]
> > +        size = s2vi.vma_pagesize;
> > +
> > +        ret = account_locked_vm(mm, size / PAGE_SIZE, true);
> > +        if (ret)
> > +                goto unpin;
> 
> I'm not sure about Sashiko's report on the locked_vm accounting here
> [1], worth fixing?
> 
> Cheers,
> /fuad
> 
> [1] https://lore.kernel.org/all/sashiko-outbox-241597@kernel.org/

Yeah, I am not sure yet. See my reply to Sashiko's email.

-- 
Vincent

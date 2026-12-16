Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420725;
	b=xLbvs+pNU+fuod1opD5IvpDW9TV+2sjfzgyWQTh5chalKVy7GFrXeIC6TWI/cV3jbsTK
	 QXNh8rIW3wlxjHH0DhJcmRUKX5TXcpo07gaiXFxw5VsExrN4EeXYgRhHmNizbydoQmcA8
	 l0eNA5maorJBuavolcwAM9uVZuKYPiCWfg/LLNsANG80iDufdeoCfkx6MPc4+JX1gBHLL
	 HzlV4pe79l2m6i83d71M6+DtwJxyHmcXg9FMzQmUnQiA/PX7Tn8qyhmIQYtdkxOfoqnDK
	 gjxNN1dTrLZJTEq/O749UBHUdnM4mb2I4TGs8RV2NIEPut7yvPnX6+D0T/kAVRHuYlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=FPu6Aas8q1blRPM4bIkAEMMhhoxYQ5BEn+BDYbAbV6w=;
	b=AJQu/Be0P4glxshoznAu5dCSMvn+R0+9HW1uAQtE3jZc9A8QsU+njfpIIg6UcOQVwR19
	 +h3BkDzabgM/n6mT67AcVY9LYAEDe9OoahpA/OQf+s3qi6E5SQG1z7MJljh291bFJk6Fe
	 MFq7RhXEjsgKpOqti3P82J3RHwmI3QRTJxUwNhUkNfN0wYJ7bEU6WmrX+uWOoDNvBfiRY
	 0i1ZrTNfwkcT601SXL5awXHqZgYrd0rZD7zlfOpMfB+3XbHDxH4IStBRLBoUmU/M9mNu/
	 w/oKCD35sW1Ffo4H79kTeiegNTKAbcP/VqY45tpFbPEC2De1IrBxqpx7bgVZ+Q5S3BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=SCmYyfi3;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B289606A322
	for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 11:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B289606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=SCmYyfi3
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so1957770a12.0
        for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 03:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797420724; x=1798025524; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FPu6Aas8q1blRPM4bIkAEMMhhoxYQ5BEn+BDYbAbV6w=;
        b=SCmYyfi30EvWdfZGqodpiQnmnzb3HRuKVwgoRZx4OIZFNm42jmEQbF2suMICeIoepV
         XSLmnJ20EDry5bEIm7xueOQ1aRWIJyOl3eV/UgXEvUOu6fyc0Sxeyp0cVPYZ9IHQdRJE
         cA4ScfaA/YglhDWB4pLNB8+i2kFWdNYPLjlPp/TnYp9hn2rVDlyiDuKES9asqtq7bymF
         WwigSvkjyPVU9LsCVL9zhsn4THdoKpnOS+/pSWtrN1xDCCJUqkW38fAF2pJ2RVIeJy+s
         ejKYY8tsruAZA15eaOVkUtMD6RBeKB0AeQTChIMEtTbpmzweXtbrH7zLUcvEmWJ3VT7t
         2myQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420724; x=1798025524;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FPu6Aas8q1blRPM4bIkAEMMhhoxYQ5BEn+BDYbAbV6w=;
        b=PjB9gGMbZS17hwCEkl1V5CNpPQ69RHccTC0/kyUOjvuN8ctNX5T7GfhFaW76F7Ls0b
         zll3/WUP/zvJFjINE9onq5WykDt4kP1Cg1CvMPM/IVprGXhxeunbE9QdGCprSMwIZK7I
         3VU80xlI3gTOgVaviXves7avmKvZdgmMqs2whrkSD2p+0O5tFb+JhXc9gz8Dm7uSqG15
         VLlsI92qLn82PF9o+6Oqc7STI9ui5UJVgZmE+VBtCXSY1RodGTPy4kHWkZVIEkFuv2Eb
         4mcM2CNrPV7y67wG+QXKaxKGYf4wkqOjBWjaj2y0wSkwWokxDPQSneJSZhM7MjNLk0bP
         ieFA==
X-Gm-Message-State: AB4q+uFIS1jObGwOkLdUs95Y68qDTluy52Y3p+gzp+GshxmKEyCUpHn6
	PFIa8wISyl01DI8DIanxxF4++DH9uTZOENv+31OiZzoj1B7NRd7AYpMPrJvnTVudibJZnV1//KI
	n3DGGIyU=
X-Gm-Gg: AZFdTZc0cAZbxEsB8GRpOO2k1p81oMYoCALTAsEqQje17IZEeVktWqkAoM85cHQ0Z4q
	VTVP/VesAC4a911sTBVbDeAbE3nXOU28s7Rv4CjaOBrWFtVXO44P/OPGhU+a9DYC24b1aFdkgmL
	JiBwlwQ+MZxfnz0iDovS4mgX2IqTbwriT3vdy80XXngD7oI7mqTwl+XrHs2Jkh2zejySNFQnZKi
	dA3nK9j57CPkQl4DvBj7DAlsj4bLAX75eQ1mqttsfOqYELCa2aMmZgQs2sTgwT2jKnUP+pJQp87
	OfMSSBN/sKox5GSZ2qc4bJqGaWoECR59Nevk8NavArqTv7b7pRH2BuOqwAUFKuZxGMutOO6XUbJ
	19pnH9lKWAjNK2NPv0w28nx+USwTTu+Ld8dgvskW57U6+0qtlWioi+6HcRwHaPYbifm+TirGhlr
	40NIXEN+9LCZZ82LFtiRLFNxQpns/3eRBefe6BSJcwhsV5i/YWvWIckJ3aXDPQvRLBKpRV8xckw
	odX82NTZlg8kNZ/QvyI0VyDGy5oEXxtoKIg9eiGRBIu1i9oNYWMr+652iCkvH3b1niKJDJQaVOs
	a/wVB5tTO+FIzlFQDetpnRvRuW3UJRil3wLHqHhybw==
X-Received: by 2002:a17:907:960d:b0:c40:80eb:c543 with SMTP id a640c23a62f3a-c566e42b74emr235890166b.4.1797420723871;
        Wed, 16 Dec 2026 03:32:03 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm5061261f8f.53.2026.12.16.03.32.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:32:03 -0800 (PST)
Date: Wed, 16 Dec 2026 14:31:59 +0300
From: Dan Carpenter <dan@pereq.eu>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
	Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v2 3/4] KVM: arm64: vgic-v2: Fix __is_be() for EL0
 accesses
Message-ID: <ayJ2r2XT8nI60L4p@stanley.mountain>
References: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
 <20261216-vgic-v2-proxy-v2-3-2f9b7b54a699@pereq.eu>
 <sashiko-outbox-272708@kernel.org>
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
In-Reply-To: <sashiko-outbox-272708@kernel.org>

On Wed, Dec 16, 2026 at 10:09:20AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: wrong Fixes trailer for __is_be() EL0 endianness fix
> --

This is a debate about when someone fixes a bug and the fix is incomplete
then should the Fixes tag point to their code or the original code.
Sashiko is correct that we should point to the incomplete fix.  If you
don't care enough to apply that fix then you don't care enough to apply
the next fix either.

I have repremanded my AI for this mistake.  But I don't think it's worth
a resend.

regards,
dan carpenter


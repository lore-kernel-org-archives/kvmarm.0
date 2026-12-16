Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420239;
	b=egMi5cZS69pdQNbZ802ud93n4oA7ajglyHZ3cmJbTUrI32fjM549eGgl+zRwjuNEcYWT
	 SrvBvTaekQ0VccOJLnijm+9mUprenWQl1NkpThIjShGMqaCvuth3cfDIOgKF1h3pSXIb/
	 x+ZBy1Agx0w9pZ/W0pfSWasm+Sh7lxCocMUXRKal9IClZNGZ0nhP2sOLgl6byICeMzdsM
	 dbdFkYqX52JYP/2LZj6N7zsT1TJuLAvOKZP6+V849FIVi3yo/w1oVZRQmsb5FeaUpEqZY
	 s6h6zZPSMYO0+RZmDylylqrsomzAHD4vGZBF130Ois/6r/xRMhjh1L9X2z6jQ24MoCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=erenZsZKiYyV0zrGTtgVDJDnXHGmOKjmGg2wl9fA4RY=;
	b=xnmeJKbsmNxT0lTzHauadih5VAFkPkiggCkYe0cSXWQ1iAoVgxmBIAN1Sgdq5+kveHHJ
	 Xt4W/3HHJ6UzhNGf6bSH8G9pHyOvxKPVWmwGxdLdOYF68Qc+cQS1EUdmKJoAeh/JAdoio
	 xq9gCNaJYX9IjIXX51nA4JLXzl79VTh4YR0JW3rcswaz7HbG4xR+BYlO3T6JRRiUYoOVi
	 Pn5nG7B0laLONH1JR7wJbSpzo2JnB7/NcN4lj3RfVcwNd8JxDsjkIX4ROa/3Je5VOqdos
	 3SLL1oX67QSziMFYyS/JUY10aZZZEau+y/XzKIRgQMg0jsUAHXKYnbPCJYorlmF482g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=FYpo3YN4;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD00A606A321
	for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 11:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD00A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=FYpo3YN4
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a9be758734so1173101f8f.1
        for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 03:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797420237; x=1798025037; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=erenZsZKiYyV0zrGTtgVDJDnXHGmOKjmGg2wl9fA4RY=;
        b=FYpo3YN4fAezoIuJ9PcH/0VLCQpgM2rG7Ql/6+DJvI90mp9dd4+T9tctEZcbOEr5Uv
         yc5G5jJAz/4b7kpbXBDJzZnuy5tZIEhU8lfk0pFYDQ+d5ErafBxTQLcvdXOBW2iRY8S0
         L4/BsloMa0GkngXJcVXrQZxWXDo6lcljZ3lyn+J6IivxvE+FnhmC94UzujTurdSVQ98T
         TWUe7Ej3Qr6K6JKX9UMacV/bkNASJtAhb3WmdkdIp3t+MCmyfl/jTjsgAcJzMv/ztG8Z
         nLiJheWqC1+lvhNsudoF2MjYQMy31d1GgkdM9d0dWZp66zCIABANz9Xi8XhRmvh0iaqQ
         ubwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420237; x=1798025037;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=erenZsZKiYyV0zrGTtgVDJDnXHGmOKjmGg2wl9fA4RY=;
        b=VGiqgyen+MsjwHtZwXskJmJ5GlGsL7BtnSg4K1KQwqWNnHw8oXEslfj7GaA9Cma6ke
         fPNYeR9qwmBuvZvyols0SLMUBNfEVXzu11+uiEnkEUNlVBb4aN+VnM31+dnGKtEsD3VI
         Cq0GZIPHXcrFh9RJ1Ng+VGjB1U2NshummUAdL/oQTjjudPTmRNNgOrOZSHzrQL8LdA7T
         oFgxVqOIdCLhhXmGfmjsKvgIhRuIcve4yFWnH2aMrt+damFyNTarTe+05TOU2KYxFgDc
         P+jElziUARHZDq8ZonHKo9EUAO52mdnhY2mS4446EX9AX72ubEW4cIFzAyKFvzsLmvU9
         6x0w==
X-Gm-Message-State: AB4q+uHmmMmSeFROZlKqY6dBFDQFsEugAHXhFFL9lZobe/NVQj271UU+
	jLEsyG10qY2fos4+kH8Yw+ObTPLp/M6AWrfTZ5LnCIbW/1MMx+E6PxZvQVUU3wzlrKaNhNYRMzt
	tt4j0lJI=
X-Gm-Gg: AZFdTZcWTV9lVC/8XINc1KioKZXGWrMhdRBCSF7roAHUgRq+XvtJCj33RtsJcsDWTvL
	7QMNgzDhJBrLlhF7lnn7K1IUWKtZIcYVkp3e3Lt+KBhZBOgdn4bOFx3HfDl6CTjyAYl2wtHW7gt
	KWvuC5FWukKDogUfXvhzPC03M1OrCj+zy+GX8WWOg13/p0YARdtBRv0JZMcLAqUYljFvidcETnM
	/A3Ky6ZfCMLUj8o/+k/EkpJ+bL4th83gNESIVOWQLRwmyCk9qYTrjiAr9/60AmNZPKjVn+/gysw
	djTBU+IuLk1OYkT6qv8g/STWxP1/FbGhzLV+snYR6WofAcFNsFOJVfIULmTPhwZaaMe3YskPNTW
	GfJTOoykmzli01MNLisvyzBRwHrGsIVy7v0SxJJgBdbqiCPhY+Zunk+9bfJ/MLZ81WBWzlmKEpv
	FR/+qmc9Kz9gETL8/+tYALF64iR4p8btPTYb7oP91i5J7TUxHSgcrIV6R5xMlgaqT4WNmPyCq3R
	KEH9VhUIaOeTA4WxRBQScC7n7sB/inPC6WUztpv/Q3QkqYp3xo1K/pomsatoawmKkAJPy5vrZv3
	HwO/z+ctDzdBopZgFYcH5wLXuhqo2fC6yRdVGJgM0Q==
X-Received: by 2002:a05:6000:2c09:b0:4e5:1d33:66b9 with SMTP id ffacd0b85a97d-4ea5e2d9205mr5050003f8f.57.1797420236940;
        Wed, 16 Dec 2026 03:23:56 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm5028517f8f.35.2026.12.16.03.23.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:23:56 -0800 (PST)
Date: Wed, 16 Dec 2026 14:23:52 +0300
From: Dan Carpenter <dan@pereq.eu>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
	Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH v2 2/4] KVM: arm64: vgic-v2: Check VGIC model in
 __vgic_v2_perform_cpuif_access()
Message-ID: <ayJ0yHJ2ly0htj3u@stanley.mountain>
References: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
 <20261216-vgic-v2-proxy-v2-2-2f9b7b54a699@pereq.eu>
 <sashiko-outbox-272711@kernel.org>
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
In-Reply-To: <sashiko-outbox-272711@kernel.org>

On Wed, Dec 16, 2026 at 10:09:37AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: inaccurate commit message and stale Fixes/stable
>   tags
> --

So far as I know the commit message is correct.  :P  The Fixes tag is
correct.  I added the stable CC because it just felt like the right
thing to keep patch 1 and 2 together but it's fine to drop that.  I
don't feel strongly about it either way.

regards,
dan carpenter


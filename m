Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515531;
	b=xlpMePRydg+OmP0A+A0lE9B0ctlYfhX+zKEZ85OuMPGHybzD4qCwlBRLfoEuuwpTYo57
	 puuKYbVwBJ6eEd1kO0meVhi+PJ3tfgYiTdcP5Wa95elEFB9IyFpY13QiSslfqVvYU+oYA
	 m46NpQ4rSd7PMa4MtLniP9Ym/PA+rjzpGI3o5eqDAXOgwetBRBgs+fUoJlCb8yKnWl3PU
	 Qwqv8ltrEyf6acKnJrCRUh9zGaY1iEIMAYEUYi9lqQreyrJ+RfF5WN/ggod+ycp4o1LA6
	 hxUPL+dyjKBOxrEi2XrSx/Xp7mhewh1ky4KY/2OrBpMsWLfGNRH2ZsJcEvp1WZU6dfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yQNUV0men8qbrLSDgoF2XW+T0sFvfcsiWKD+lTAAfsE=;
	b=uMjd6eR3pE42tHT9VSXhplMUPE3kCKBRvK+yfJwvENqll3X+tty7zHchqJqoleZ0rfPa
	 2oAvmgel+AoTUuth4AWcl8T85mUGrDNZzfQjwMCoKOilvBia3IQDBm9iplXgY1Zsg4OiJ
	 3IWA5vIPBl+412J/la1fvze3oZvq4wzjU+LxElQTt6TfhexXnLxxHMJxOKsVzPsO2DXtC
	 0/A5GbkU4k39OpTuNirJ1KYUfI2Xwsvg5N7OFF0Xt718KxhytB+J7eCFjd5LXm+pLZ9gr
	 xSOy0649gkidBc+zvqfRo/21utwE2g2jbumeA9FSowj+tjQE1c6D7P3/MsRK+elKJfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hLFLkrBt;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B88606A31D
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 13:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hLFLkrBt
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so7662915e9.2
        for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 05:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797515529; x=1798120329; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yQNUV0men8qbrLSDgoF2XW+T0sFvfcsiWKD+lTAAfsE=;
        b=hLFLkrBtIqhQhGe4lPsiDAFUdN6Kw14avaMNwL93cCoz2y7ctPPIeYyDBMU7UYJiJj
         2PZ/ca02ip81RBdAXSXDTWqJ/Fjahd4EDZiyMiLJM+r6x2yMFyJPMku8X9eYGkk0t58c
         3j6juw8T2jAYB3+eIlrv66CcDurUmSYLaaY7D2Fy8N4BfOBujHW9T7M8K8STKmieLKzR
         x1nkQoeCpJ3qIb4xH1Nl6fCGZkbyPqR8Wu3uybJR9yEsWsdw01eGR5isc4go4L3oInhL
         1fnY6VqiclaMSfOoIr7W7sqxFEdQRNJBSjAofeGGcr8LkZi24FLxmc5kQ/i5wNr6/WFV
         39zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515529; x=1798120329;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yQNUV0men8qbrLSDgoF2XW+T0sFvfcsiWKD+lTAAfsE=;
        b=rXel0WzFjxXoo3Ki14adsb28tAyeR469s7az2OZ0ct8ppbR2mOM3lcX6oifkHHLIhm
         9q5GgratZrGDe7rVcNwppF/jDGU/mBnUYNGykd+4syfeyam8WvSeMCH4LBN1pRIzcSx3
         LhXmTwiAXuzoAGlsqPBZ6OjKdr0e9B1Hwnck15pWSNbtLSOeTAYj7XKSYOjpG++73Idu
         +ePV1qrGwBO00ZSCb5DBYm1dTNBX0nEoSKAsvtcb+6dSvtfm1QArnUAT4IOFufOfcnMi
         Q7/d1XxTuzr6x/Sl1vZXc58uk6PDUxQi9zjW9vw99mfUqHgoxomj+YfLw0dGgd+N3RM/
         +5Ww==
X-Forwarded-Encrypted: i=1; AL+hErFjG8a9n5lQ/Tvcat9qOJUYM/5dQY84CEez5h2W6Gs9kAoKXvxzGh2hC/AeKHj6CiO2x/6ay8Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uHQj6VjQWllGUSZ1MvTZp6QEqg3czn7HDm1rr75a+GDTvZBg1pi
	+Pg678YOKgPToLQ9WFTgbKqwb5e4s+nffhbE06ktqV3UhATU8+fZZ9XVSFg7NV9Gwg==
X-Gm-Gg: AZFdTZeacP4zpkBHC6q5azaEpRIRxuHQvfP0vL1tvUHxDLq7AeJ4BO2NTFq3v6rl7Vw
	zvlo9H3+3WnvWzFpzuG+/MXoOj2Bf/rjVFFHAoxDTng7entA+cTvdEYVFxtHC9/YR6/3nG+f3xX
	sKmPJOPaiZgxV9biMsyCZkUO7EV+iSlPx3/KsgvMCOw8i+w8D2z6tOp+h/9yAuiSXhs5qFqrIZe
	QYwqlp0F7DCzaZkeeLrqc73ScqWg9wTrzvNvKhmmECL37d6dOoAgEODMxCVEuw8muX6B8q+diUA
	YJU03M+iVFXLCTpjab0OXK8Jc5/R1sSRYC/sQOu1dorj5ea05SPq/nOb4qeHx8MFsTEAjnSsO9v
	4/bGiMbMGHOxWVmwLS2r9YYX0qLVnqOaaTQsft6Oyh/3XExd3LZzbcg6tJrG+Mn7swmG8auojsc
	CGpsJkEAkCLU4dGXw7KmpJQa6YoQK1AGx4qC2V5MfFzKqBlKZo4PcXjOhp3rLmriTXL0b50czFh
	PegfOwAGJbF2YzgjojoXpaeV9F3c8hi+KrC0WJrTkW8fSr8i6akRKYp9HVqRpt1RiO3ehlxsUa4
	WHyxtGNTldDoyLQhp70RQiSjn1hFRPTCXkKqKqJI4w6yLteyF6NOQNI07BVXyfwLjFq4Gzzl+e2
	CPxn7bfh20eMhsXQLUO1PdYJWZcQkwnWBKmihqvgod+d14YmIXcee7OqDCOjokXw4
X-Received: by 2002:a05:600c:1d02:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bd9e0b40b9mr30765195e9.8.1797515528846;
        Thu, 17 Dec 2026 05:52:08 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm218869765e9.14.2026.12.17.05.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:52:08 -0800 (PST)
Date: Thu, 17 Dec 2026 13:52:04 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Dan Carpenter <dan@pereq.eu>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev
Subject: Re: [PATCH] KVM: arm64: Accept a full size pKVM fixblock
Message-ID: <ayPpBO_f140W-WF3@google.com>
References: <20261217-arm64-pkvm-fixblock-exact-pmd-rejected-v1-1-1a8976c3322f@pereq.eu>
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
In-Reply-To: <20261217-arm64-pkvm-fixblock-exact-pmd-rejected-v1-1-1a8976c3322f@pereq.eu>

On Thu, Dec 17, 2026 at 01:52:37PM +0300, Dan Carpenter wrote:
> We want to accept a given block if the offset and size are less than
> or equal to the max size.  This code only accepts for less than so
> change the < to <=.

This commit message doesn't really explain the actual issue. The existing check
skips a memblock whose end is PMD-aligned and whose size is less than 2 *
PMD_SIZE.

The found memory is only temporarily mapped and the loop would just pick another
memblock. There's no real world platform where this would entirely fail.

So for the correctness, sure... but probably without the "Fixes:" tag.

Reviewed-by: Vincent Donnefort <vdonnefort@google.com>

> 
> Fixes: c353fde17d8f ("KVM: arm64: np-guest CMOs with PMD_SIZE fixmap")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
> Note. I don't have a way to test pKVM so I haven't tested this on a
> live machine, only on a simulated environment.
> ---
>  arch/arm64/kvm/hyp/nvhe/mm.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/kvm/hyp/nvhe/mm.c b/arch/arm64/kvm/hyp/nvhe/mm.c
> index 83b74c5223c3..0833ff7e489b 100644
> --- a/arch/arm64/kvm/hyp/nvhe/mm.c
> +++ b/arch/arm64/kvm/hyp/nvhe/mm.c
> @@ -412,7 +412,7 @@ static int create_fixblock(void)
>  	/* Find a RAM phys address, PMD aligned */
>  	for (i = 0; i < hyp_memblock_nr; i++) {
>  		phys = ALIGN(hyp_memory[i].base, PMD_SIZE);
> -		if (phys + PMD_SIZE < (hyp_memory[i].base + hyp_memory[i].size))
> +		if (phys + PMD_SIZE <= (hyp_memory[i].base + hyp_memory[i].size))
>  			break;
>  	}
>  
> 
> ---
> base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
> change-id: 20261217-arm64-pkvm-fixblock-exact-pmd-rejected-038cc77c3f3b
> 
> Best regards,
> --  
> Dan Carpenter <dan@pereq.eu>
> 

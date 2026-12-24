Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798090654;
	b=X2nulHZo0F3cayr8EGWLdAHJRpj8J4/KPmbsepUgoi39b3UZYDJt7siS8CauaTSalXIR
	 Kj1jcNZPaoEABtW/Qz3ajUIR5dRKmMHz2Gsjg2vKKOihxOp6N8zZexL0J3QCuJl7oKo5e
	 DKbMW6RX56TrLMwiLyTk9fHGokz52O2B49NUjjP62L+JOhQaHTEBhdvSNALjZePqNyl/L
	 c+5zv+yv9VZAe0jbKS8Sa+4juYacWwIjG7k8E/jDs4rXKLSM2ZFu055+JUc6W4KgRla2D
	 coreIeGSa81P02DaJvTsDItwm8gcn9Ypl+HT0f5KB6DVBdYG6o3ClaJloFlVyy+3UmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=A544WCjC2JvzLnYpJ2jISOWJfXubMjF27+oVtkmH3kg=;
	b=OrGNeQzXRLzq2PKBNI196gTwQMA4V9fQ8HO0BlIIoHpFYEWUjAA50zeR5p+1Kppo1TJo
	 pe0WO/CthN1rW3oAPQkoZqVQl/POC5IdvowoZurQE/YXsJXCDXdMNERkkIS/9lEDcsdpE
	 AzX6272jjqz7qpV52anwPpKNGCWb/U0C+PwsrU0wTLUzWAChnasm6wEEtDg8UOQGt8eAO
	 kO04Zexm1MoTZGn3dq0+fDhAjYFFjV8I0GL3s4vP9Kze3Dsszs6+1Y8GO0iRphMW1vgX2
	 Ia592qFGMKkmi1r29PZhkFOfKGl5Rpg3oL/Uw1IE0JikjB5jDHWZXelxkpq4eb2JTkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=R37S8bLQ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D4B606A31A
	for <kvmarm@lists.linux.dev>; Thu, 24 Dec 2026 05:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=R37S8bLQ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so17487745e9.0
        for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 21:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798090652; x=1798695452; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A544WCjC2JvzLnYpJ2jISOWJfXubMjF27+oVtkmH3kg=;
        b=R37S8bLQ4KVXwf8Bgaps+Vk83Blvgt9GsfsxLPdfFcOlkQDS3FePu3Vt8mHaaymnxe
         u5DoGPWVByqqyzKaOk0866pMtp5cc+2llD5mx8fXiMR35XrmDWYW32cWJpJYu3oeGKfQ
         vuNsqC3Zbfhl6TJTlQ3AqiWE46L2Sv/N9XSY27nThdf5oRAVjAYSzTtC+zs9k4v6YlNM
         APOFrtksI8n95AezykECwhUyp+cH836/5SvBJm2X2vBHlfS3qt6B3jt2YMwPE+xpPNiZ
         oq77hFICjPwwinhce7x/kg4rTjgSVr4IPQtmpBNl7fw/NiOju16FujffK8MJlH+il6IA
         K7EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798090652; x=1798695452;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A544WCjC2JvzLnYpJ2jISOWJfXubMjF27+oVtkmH3kg=;
        b=W5QoYTc1BEOZ1I6xlAhxWBOKVYIxaOm1Z96FPSF4hbcKuiU4xChIw7rezEsvdlDxRL
         PrRfVRBs4UOMtyLl2k1HDOnr5IsjvfNcqZ1QkBiFnni1TWvRCuPUJ+lK0c+kQhHLEKKD
         7CeYocafow3rKmhYiX/vlG5isl9jWU5eE31oKEOFSEIgtNTyBATADc+Jc8nInW55YO4S
         H5AHROtNoy2Un+1RjsNY/HiCcUyPM1Web6gJv1D+b7I+/8xUTUqfzdoQLHZalsgOLuak
         ptoGYEThm25oksO85imnM4Ns+1zwqGmXHJxr00BUi9T9uVWUonK0Tln5U8VE/NPoL8TF
         u1+Q==
X-Forwarded-Encrypted: i=1; AL+hErHveTJzZlJ/rBfxv1NHIVss8ApwrKEHhzjLT5mOjBfr7zXXrU2naylaaYaOaz+Nv5lghwI4/OI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGcZeaNJYaTbBDfMe6CTavC87UbjaHSvt0kJG2sVYcj1Va5SrZ5
	5gNwei2y5X5jjjjRWKdagq4gpXjv8wxbAdK0yyfbT/se8JEJNYRNIt5XHuhQ0/yKjH0=
X-Gm-Gg: AZFdTZeAA09xp5sUBuH8tOO+l7ph7QVGGvnqtWhbvsfpVSrGILwFMOhNTZOw1gLItHK
	wLMlnPTaod6vhSUb3xg+yYf/bQgVP4xb5YBwtBaV4nwyTrKUldNJLs8iLHYQRDftH+YwAR++FhM
	sNrXUyS9/CW9BOxkDhI5AbGV8kdWyJYhPQFZM/hawZkt9Huz4vfTO+yhyeV9LHIlIo6i60PnWe/
	2UrQVOd2quEvBRns/35VJpTUeYmWAPwRXXYeVduIaqmBnYoqteCuaU8O7iNVk47ZggPxxizsQJg
	vUTgu4VLj016tgPwyooSC9S2YSHhwGdVlDZBzX+PHhcIcs4+aEvfB4bAHwETPly8FTovqCy7Sdz
	ZGP2VVd/SOl7ZacppRwsewGa+UHLtu2155587xL68yrktldJGiYmLWWDHVvtaZvxGvSsmTvcC10
	AG+Q+ZggkzItTrn3DkIIfpISv/nrLc4+XVU5NIAMGLzNIn1muKtz7fz0/T2SDCMzbDn3KVCI24i
	I2ZSJudULCei/cn7xwQBPMjlkgc5Y1TxBu11LyA0AnY+pXeYKSSnE5CTb6sRdmc0nScjvYxsz+s
	3uoaUH6Xv5rEJBtWBgP/FPMk/frnH0qpiWhAZxYZ
X-Received: by 2002:a05:600d:650f:20b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bdcf891513mr87729785e9.7.1798090651206;
        Wed, 23 Dec 2026 21:37:31 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm374397735e9.4.2026.12.23.21.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:37:30 -0800 (PST)
Date: Thu, 24 Dec 2026 08:37:27 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Oliver Upton <oupton@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Eric Auger <eric.auger@redhat.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 0/5] KVM: arm64: vgic: Fix some minor vgic initialization
 bugs
Message-ID: <ayyvl59iZePA1A_I@stanley.mountain>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
 <aywpGSfJYpr282mA@kernel.org>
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
In-Reply-To: <aywpGSfJYpr282mA@kernel.org>

On Wed, Dec 23, 2026 at 12:03:37PM -0800, Oliver Upton wrote:
> On Fri, Dec 18, 2026 at 02:21:02PM +0300, Dan Carpenter wrote:
> > These are minor bugs that affect vgic initialization.  They come
> > from our formal analysis at Pereq.  I don't think any of them have any
> > effect on real life, but they're hopefully easy to review.
> 
> Besides the sashiko bug and my changelog nitpick this all looks good to
> me, care to respin?
> 

Yep, I'll respin.  But I'm out of office until Jan 11.

regards,
dan carpenter


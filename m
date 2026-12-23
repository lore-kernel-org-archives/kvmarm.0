Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034471;
	b=sVeq3ocMk1/zssuQ3CJzrzEP7SujX7gPvmw/zoYkNimLbV37GU/pQPhMPJsEAlyNxeRh
	 62qg0cEqSCT6o9XYK3mBZHdy8lD48HzxHP7aRLYJQ9xgzsb0ZT5kZMWRaYcjUfSDJltkU
	 d2MT+w3q+Xjk2SZwEKiYyX2wWY7ekqowjbeCFkVH/ZBj6tGaVi1x7KixwBL9XyZUfvNoT
	 uP1AgsARYWy2u8xc9cLYvnhSEhtgk6ivUYpgiEsr7ZbGxhJpWZYkRxG4P06xMRL65+BMf
	 CWuky85SG0CWAOt9MlhWQTdRPgIxvLFWfdBW3hswdYSYKXz/cIhccY1SW4zkBWr1mVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kGpASZa8RAhpFO5Rh4R4huRNNYUQfG/DPaTInYZRpkg=;
	b=GNbK3m2fAcOIjaKPErqZvObLg9C0C09ye0dMelfCQXKCTfRvjZ+yRJRug0obakZd9Lx/
	 6YKZYwH+a5BOmbN6ukk+UKxFyEL5CcTwZaEpJ0N028SybDTFJhqQsDDYU8EqUmsDqlfPg
	 Si2b9NiHJLHprlpALdq6SWgDeR5Ti4ohwIPFCJ34F+KyCmcaWllJU5FhvLk54Cl+zpIR8
	 EwjUQEfYWlhwhLVBrdK2FK/vmIuNkiQ2ApkNncKRBIaEt/+Udga0Te50bskAQU0PdQXsV
	 L3L0VgwvKhT/b7B/iVBdsfVJcwzg/b4dGC3cyOVIO8S3fshGSaIo7nEw6uDz4XGQ/SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qeNiEKsi;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019B1606A333
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 14:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 019B1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qeNiEKsi
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so852602b3a.1
        for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 06:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798034470; x=1798639270; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kGpASZa8RAhpFO5Rh4R4huRNNYUQfG/DPaTInYZRpkg=;
        b=qeNiEKsia3p1RJ+BzLY8jF36OeAXB+ctLmxhSOlvMwAcwslWqQkvXwTtIVXputeWe/
         +Lt3iAi3LRzgxcgmPfBZwxky+jOsa3H73zlW8AYnWt52HVrm7U9a2Ur4NPSg7KTO5Me6
         6Zp09r7KH/IZ6J//efU0hR8MEjRdtHN6y7Nz+mjYKlDn65RK4v6K5+26Sh/4z1+qus3s
         mFZ1Mjy+uAHWMKPwW9E/isY+JQYpDDPIb//2oVNrxUAbHOQr7nARoYl87Ix1zFSYXius
         BIusNb7Oc65uEy2fzN7hxjNuOlYdGrDg+MK7G7ucvygcOswdisC+8WldAJ4bc4O2J9YE
         uNRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034470; x=1798639270;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kGpASZa8RAhpFO5Rh4R4huRNNYUQfG/DPaTInYZRpkg=;
        b=egLP57L7LklCuaImzfx5hQ6RkNNIvFlPCeCangqpLnVldhrD4ZKK92LBO7OKffkrrV
         glDT42ZbO9s85DLGGF5xSDk7TQVus8kLEUmk5eUBp9ThNCEPQHZeFS1i9cbqXRpJtmuN
         K2TjnCvJZGtpaNKPfqEr3lqmsiZ+TTxloDl/Z1claAPTYZniiJ7dwsfu7FZNr9XaUXwy
         KfeKk+g1dh1ATRXorvSoqWwgxruPP12mh1r0hu2kSqLQtZjCWhptNOTXnZm6fsPFIcLo
         2XU1yjMnAwEuLKhr78lqpj94ZOypNMUJ26WNOK2u6QYs+iq9SMH9ntbkPpdI5thLoLdr
         OFoA==
X-Forwarded-Encrypted: i=1; AL+hErE9vXKAmd/NImO49OIXcMtbZU5HkMECIEl1d0uUXM8sZ5bSYlguRxh3VMgFHBurFGI3KssGUiU=@lists.linux.dev
X-Gm-Message-State: AB4q+uEsrbG4Etr7RXH1d95IgntaYwoPeRZ0dl9TT1N9Z5AaMRR/xcY2
	drc6wI502foGNMMAVOzJkk1KGisApnP7kFsyHhzA43UizWdmVGsOV152
X-Gm-Gg: AZFdTZdn9I1uQilxvG04mqmORTeGYDFOktw7kYV3ROm8GUbWELbsCs3cLkyrwUCVBCy
	FXrZe2OYMdOJGGN6XX8bEVlrtTIyOc9QnrpzLtDQD62RZt77Jm5lTjRkTAi/DPI1wAkF2m9wJi4
	alAxh0nnL9bzbGwpGJlLyRlcIJ3EX0wCBEgPWqmRNumOe+i3lN+T4MQ7tXT+haV2DFXttStMZbj
	9Zq49jYpeZXrs4PlU43WIIAWU+ZMMgrVlBFGbdGY1Bb2eRU45KQknr+hkuYAYch5sWqBJhDWmwQ
	p1vXZs1+ilY3TF1pyYX3S/jIsoE7ADDxTUuuWy3PDwSuEOl+4rVcHsav7qnYkY+4HaE6Vtgv80S
	loAuD26G1LGB+ewy52kZ8NsOxrjb6Xinbzi+SoCXPLGV5kekvapC6j6kYpj+2WDAC4jiNdyBOtL
	VvkOsB2Cbah2Die7RAKZD0c+mhK4/PIXV5Rn7y4rbbCR0rVqrD1sGUOnsQz4Nd9MmXAm4d/dxNv
	5Be1SEjGzoZv6xa7lfwbmHGunT+N3vmW+i+HJ1wCTXOhCZ1dEeklZIFUOa1//Fm+VLFhm36ly4Y
	2qxCj57EFt3lmAcMZvzDnx38Ar28mcR+N2PxNkRqOPPjYWjYVi4RmYRsuHSQmqEOZ8V0VcGuMA9
	cPKIHC7A=
X-Received: by 2002:a05:6a00:99e:b0:8e2:75e1:47a0 with SMTP id d2e1a72fcca58-8f274d899e4mr4334837b3a.40.1798034469603;
        Wed, 23 Dec 2026 06:01:09 -0800 (PST)
Received: from [192.168.255.10] ([43.132.141.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b372sm10971292b3a.13.2026.12.23.06.01.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 06:01:09 -0800 (PST)
Message-ID: <3b299b0c-ead4-4ed2-9794-b8fb15de6f1c@gmail.com>
Date: Wed, 23 Dec 2026 22:01:05 +0800
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] KVM: arm64: Hide AArch32 ID regs for NV guests
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
 Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu
 <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, kvm@vger.kernel.org
References: <20261223104442.76038-1-likexu@tencent.com>
 <20261223104442.76038-2-likexu@tencent.com> <86zetw2pq6.wl-maz@kernel.org>
Content-Language: en-US
From: Like Xu <like.xu.linux@gmail.com>
In-Reply-To: <86zetw2pq6.wl-maz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/23/26 7:36 PM, Marc Zyngier wrote:
> On Wed, 23 Dec 2026 10:44:41 +0000,
> Like Xu <like.xu.linux@gmail.com> wrote:
>>
>> From: Like Xu <likexu@tencent.com>
>>
>> NV guests are AArch64-only at all exception levels, so KVM advertises
>> ID_AA64PFR0_EL1.EL0 as AArch64-only even when the host supports AArch32
>> at EL0. However, AArch32 ID register visibility and reset paths still
>> follow host 32-bit EL0 support, leaving AArch32 ID registers non-zero
>> and failing the aarch32_id_regs selftest on 32-bit-EL0-capable hosts.
> 
> And you know why the test is failing? That's because the test is
> *wrong*. If you cared to look at the spec, you would have found that
> when AArch32 is not implemented, all the AArch32 ID registers are
> UNKNOWN.

UNKNOWN is not a bad thing for hardware implementers.

While people who follow the so-called KVM ISA can also create a logical 
loop.
As long as there is a clear and consistent definition here, it is 
acceptable.

https://lore.kernel.org/all/20220913094441.3957645-8-oliver.upton@linux.dev/

> 
> Therefore, *any* value is absolutely correct, and there is nothing to
> fix. Apart from deleting the test.
> 
> 	M.
> 


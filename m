Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382916;
	b=K2CRVw9kTxJ/2MDKvljs9WKnymFjA2A110G4V8P+ulYyCWPNAz5PAD8asgkZgOP1vRvh
	 cM21+/9vVtuzykf0uCWNg4wQE9RpD3TAByR/1wV36aqm5rCENQKJ4++1Q+HLnXlw+9Swe
	 2Nm90/nNQvjQS5gUMNgIx2cjVLUBJ+9xOfznX15db8AvcTmwIyGDCAsA3CCEuatGJ0HsT
	 OsVsfxcvP23yOyCwZ8CBa259RH5AZtY3DFJmsfAftgTEeVRFeLK2b6JecMAYNWWwViDIu
	 Cs6ZX/aghebIQM+FPa66COXumce4Ja+JuUAGA8ZUN9CK0j6RZYuqorQluyx3/x7+zjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382916;
	h=Received:DKIM-Signature:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:
	 X-SA-Exim-Scanned;
	bh=BuePg9zv12bSOKYz6A+lyx7s70bQrjJeI9WfQHVbNLc=;
	b=B1gJehqGQ55tHUSEf/Qy/7mVFVeQFwsVr5A8mbbYfhAb4fpuz0X/MTWCs/UZxeAXpAbG
	 +d3VHhewomVFK2GfJ1p7LgkDNAsNmYD+1FRwWHG1syDqIllgwEkPilFvYyt50rNuyAz83
	 eRUkqn37kRygd8he5wZpQ2Wbs7iz5AoD4igm2bY7d03QiUhZE+gSQRKTbELi60hUYl3if
	 2iTpMakdYCOt71CTpuzYGKaHsJceNjy8HjX+txyJjkfmm6gDYwBckv4tokIi4XLvhEYPR
	 umQbiBsdiDrFj4BKX6c9gz79u9HARVqnM+rIkWedf4U/P0g9UyqzWfU1f8PHp1L7Z5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mmp0aqGs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95702606A32D;
	Fri,  4 Dec 2026 11:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mmp0aqGs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 697DD1F000C2;
	Fri,  4 Dec 2026 11:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382916;
	bh=BuePg9zv12bSOKYz6A+lyx7s70bQrjJeI9WfQHVbNLc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Mmp0aqGsSqRwJ/T9exQZ1XRX074SaRVp9uVMgYtXj4g5ES6nbTavfERgcv5Pzr83z
	 YOc3azCu2Cj4MCuo2vh1j0zeacKnzmwyCt+Nffw7F/LWDqa/1o2guzPrw59oLuLTz1
	 HVHAb1OoyBF4j/5GbCes4fc9gydpTPKEgVGV0yPW+G8MNExY9WiuI3wumskE1J83Pd
	 EtYg2hVReLrGN07BSwWxHg84DU9kYuFs0n/uwl9A73PDSBGTcBI4ZpmmQyxWET8MOC
	 nbYxqk3tEWbMV5vcDk/1GZbBPfk5QW5whHG7fsNKma6j0Fk20eHaIGWlHS4aVdpxBE
	 1SK1V3ZDWt3Tg==
Received: from sofa.misterjones.org ([185.219.108.64] helo=goblin-girl.misterjones.org)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZRFy-000000074ek-18iZ;
	Fri, 04 Dec 2026 11:15:14 +0000
Date: Fri, 04 Dec 2026 11:15:13 +0000
Message-ID: <86y0a5wb3y.wl-maz@kernel.org>
From: Marc Zyngier <maz@kernel.org>
To: Steffen Eiden <seiden@linux.ibm.com>
Cc: Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Andreas Grapentin <gra@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	David Hildenbrand <david@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Friedrich Welter <fritz@linux.ibm.com>,
	Gautam Gala <ggala@linux.ibm.com>,
	Hariharan Mari <hari55@linux.ibm.com>,
	Hendrik Brueckner <brueckner@linux.ibm.com>,
	Nico Boehr <nrb@linux.ibm.com>,
	Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Paolo Bonzini <pbonzini@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-s390@vger.kernel.org
Subject: Re: [PATCH 01/12] arm64: Prepare for sharing with s390
In-Reply-To: <20261202-smccc-v1-1-48340e2737b6@linux.ibm.com>
References: <20261202-smccc-v1-0-48340e2737b6@linux.ibm.com>
	<20261202-smccc-v1-1-48340e2737b6@linux.ibm.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) SEMI-EPG/1.14.7 (Harue)
 FLIM-LB/1.14.9 (=?UTF-8?B?R29qxY0=?=) APEL-LB/10.8 EasyPG/1.0.0 Emacs/30.1
 (aarch64-unknown-linux-gnu) MULE/6.0 (HANACHIRUSATO)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: seiden@linux.ibm.com, oupton@kernel.org, fuad.tabba@linux.dev, joey.gouly@arm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, gra@linux.ibm.com, borntraeger@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com, david@kernel.org, hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, svens@linux.ibm.com, fritz@linux.ibm.com, ggala@linux.ibm.com, hari55@linux.ibm.com, brueckner@linux.ibm.com, nrb@linux.ibm.com, Ulrich.Weigand@de.ibm.com, arnd@arndb.de, pbonzini@redhat.com, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, linux-s390@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Wed, 02 Dec 2026 14:11:39 +0000,
Steffen Eiden <seiden@linux.ibm.com> wrote:
> 
> Add s390 guards for arm headers which reside in include/kvm. This allows
> s390 to use headers placed in its arch include/arm64/ .

As I said in my reply to another patch, this isn't an acceptable
outcome. If you are taking the full include file, you take it all,
without s390 stuff in it.

> diff --git a/include/kvm/arm_hypercalls.h b/include/kvm/arm_hypercalls.h
> index 2df152207ccd..5ce4c2d43f9a 100644
> --- a/include/kvm/arm_hypercalls.h
> +++ b/include/kvm/arm_hypercalls.h
> @@ -4,7 +4,10 @@
>  #ifndef __KVM_ARM_HYPERCALLS_H
>  #define __KVM_ARM_HYPERCALLS_H>
>
> +/* s390 provides its own header view */
> +#ifndef __s390__
>  #include <asm/kvm_emulate.h>
> +#endif // !__s390__
>
>  int kvm_smccc_call_handler(struct kvm_vcpu *vcpu);
 
The real question really is: why can't this directly target your own
version of kvm_emulate.h? My hunch is that the problem is in the
generated path:

$ find . -name kvm_emulate.h | grep arm64
./arch/s390/include/arm64/kvm_emulate.h
./arch/arm64/include/asm/kvm_emulate.h

Shouldn't the s390 path be arch/s390/include/arm64/asm/kvm_emulate.h
so that <asm/kvm_emulate.h> reaches the correct file?

Thanks,

	M.

-- 
Without deviation from the norm, progress is not possible.

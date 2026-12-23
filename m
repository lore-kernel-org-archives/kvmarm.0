Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055074;
	b=lu8jDtFJOSdb9hP3/JbHGsw3nb90naOfd8ovh5yZim3UsivgJH82FWbIOsYJ1ZiETgfS
	 lFNdZVc+LhFOCdAYjU0u5jrb7v5/RxDTbNmY0vAkQbcmooBzJxAjRbunIw3ZyVnOpzjd9
	 iZ8SoqpEQif4NT9GkCFqXkSn63rVkeEw0gckRRUG9ORm7N90XWYuGCR2XcvrGqSQLHzvb
	 opzQ5O4PzFw2Qc2AStr4McG+A2dNAIjnye+QjsAdns/RRwhVcTV2sjzQsYDd4xjv6M+aY
	 kCz/k/ER5F2ZHzEgzlZLYmNAtrYQFANA9sakPnsIouscwgqsj1vLAIRBWjuBJquXKCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055074;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PYprkb/roLy1ZyLO9RUQA8XXq23kuDLMVDuqfBOq5p8=;
	b=2xcv2D/O/+4YEmUSOCsaDOUb5xGRwIwMtwvvorduntvzRyOFpeKx/N/qn44U/J3gwmV8
	 CrqspEcFk15k/phQUznPH4XhPVmudZxT6wh7J5/9M3ZE2XdYQFVQpdHlpZeSXjL3WWAfH
	 at/tuXASCSzoUxhCps3mQHuexZHqkCg8FHV3ZYIEC2t4wbu0uSpc+rFrMEsME8xhlDOV+
	 LnYBSCQooNSaJLN5iUJ4SfZoBvp+cyaqmXKo3AW//jBELpn8KU7oVcnBMlPug+INh0H6g
	 RrZGkm7QeCE7aTkV6b0TG+ao/xRHxJ2pKf4F3a0Ur1iNLpJizV4Np1eBt8Tb54j0oOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAswuC76;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA65606A31A;
	Wed, 23 Dec 2026 19:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAswuC76
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 102AF1F000D9;
	Wed, 23 Dec 2026 19:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798055074;
	bh=PYprkb/roLy1ZyLO9RUQA8XXq23kuDLMVDuqfBOq5p8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dAswuC76GSr8+AMo6WX4fhJNR2N7yI2eNIow3G439ntRo7eX7wQcOpRr6s2I6hAp5
	 a8MQm7mS1R86CrSENIcvgJjQZqtpRsDEuoW3OVQCxqrbF4d2YeR5TsH5QUbZgjXlqV
	 QHAEqHZ8DIqgY4dcVXcg+rJ/BYWMhh5tCFKtxAOERQYKljFFTCHKeLy8mxOpWXRJa/
	 hCgUdlypBsjjoeAkkys8jAZUjUiCXLrzl1m0GiWEVqs0o6vA2QuBy2KcCR6+LHez0c
	 F70hSlMQI6Iqoa2mowBw0c9VXKU329iHG39f6pI9F9gAE60kw5MkaXKccW/xa92LKR
	 VCDTtZY3ALY0w==
Date: Wed, 23 Dec 2026 11:44:32 -0800
From: Oliver Upton <oupton@kernel.org>
To: Kunkun Jiang <jiangkunkun@huawei.com>
Cc: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Will Deacon <will@kernel.org>, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org,
	xiexiaodong16@huawei.com, chenlijun42@huawei.com,
	liangjiechao@huawei.com, huyuyi1@huawei.com, lutong14@huawei.com,
	yangqinxiong@huawei.com, wanghaibin.wang@huawei.com,
	wangyanan55@huawei.com
Subject: Re: [RFC PATCH 00/86] KVM: arm64: Run guests at EL0 when EL2 is
 unavailable (PVM)
Message-ID: <aywkoI1J3m1yS_4A@kernel.org>
References: <20261223032939.2588-1-jiangkunkun@huawei.com>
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
In-Reply-To: <20261223032939.2588-1-jiangkunkun@huawei.com>

Hi,

On Wed, Dec 23, 2026 at 11:28:08AM +0800, Kunkun Jiang wrote:
> Hi all,
> 
> Running KVM-based sandboxes inside an arm64 cloud VM (L1) normally
> requires access to virtual EL2. The underlying CPU may lack support
> for nested virtualization, or the cloud provider may not expose
> virtual EL2 to L1.
> 
> This RFC introduces PVM (Pagetable-based Virtual Machine), a new
> KVM/arm64 mode that allows a VMM in L1 to run an AArch64 guest
> (L2) through /dev/kvm without virtual EL2 or changes to the
> underlying hypervisor (L0). The name PVM is borrowed from the
> x86 proposal [1].

I really wish you stated intentions on list prior to sinking time into a
full blown implementation if your goal is upstreaming. The x86 PVM
implementation hasn't gone anywhere and I'm not sure why the expectation
is for it to be any different on another architecture.

> PVM aims to protect L1 and other L2 VMs from a compromised sandbox.
> Within a sandbox, the L2 kernel and its userspace form a single
> trust domain. Mutually untrusted workloads require separate VMs.

Does this actually accomplish the stated goal in the end? The usual
argument against nested holds here IMO: doing PV requires a bunch of
emulation and shadow paging, both of which are prime candidates for
hypervisor escape bugs. Seriously, look at the track record for the past
year.

>   1. PVM allows cloud tenants to isolate sandboxes in separate KVM
>      guests within a single cloud VM. It requires neither virtual EL2
>      nor changes to the underlying hypervisor. Would the KVM/arm64
>      community be open to supporting PVM upstream?
>

Ultimately this is a problem best solved in the L0. That can either be a
fine-grained implementation of the architecture (i.e. nested virt) or
some coarse-grained PV interface exposed to the L1.

I don't see a lot of appetite for this upstream. You're a paying customer
for your cloud infrastructure and can ask your provider to do the right
thing instead. We are barely treading water on maintaining the *current*
pile of crap that actually sees a bit of usage.

Thanks,
Oliver

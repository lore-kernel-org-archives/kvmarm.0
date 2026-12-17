Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530830;
	b=vKUmXkTxS9ppDjyaGxqZpDaIggVGt/xEFLs6qA1qI1CRnCprmq3vpx7V0js5LWFOS8bX
	 AZyEODRSBsSjGeLZBtUDCmaDlRkSTOOgwfbodQ0Yn4KkoTYGf7icWC8EXfCMjo6ytvPJ1
	 7YL4Y0T6Q0IzLs3SzoXXMWKZQENOWa9yDbU3wCW5wRiT814CagQV6TLQRX6vbFkheKGfz
	 I8acms4GkfvpAAz6XFZJhxtnm2O9ELE+VqhP9gYx1HUxaG94hA4aeq/lVjjNfMkF25tto
	 3+NxN9yOKhC9cixJIa6zhH+HpdkMSUNBGSNEpp7rPy+x5I0gjvk/Jl37FH1vTcKOz2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530830;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oHvBrbAeL88QWPa3RqUbVoWozDxo56cbBRbQISphfNY=;
	b=G2e/AEpdP1tCR0URgZF3eRuj2VxuwMfNyHQS1OChuS9Jg2tW49LRr2+BTihPUwKlp5sH
	 YRENscbjUrAUpIPHV4s5StfNBxL/9h8JlxB5ZDWipIOD9BTPszhQODUMCOPaUGEX2bb+X
	 ocSN7RyXxNuRFqh9T46FNEoUGIsu4N0WRGHB5MWiS0kEbNrtox4WKRZ1+/l5BEy/kZDfF
	 93t+pZOTuUH+DsudfFwFSoaxOCoZFbXO/ULb1hLo2LMwmA4QolcC2M4QOXVZi/IRKx61t
	 WboxRPbQOZJoYiaDpAI9+aaAx9HnqMF6H+uE3nGYy66YQW35/dmHHiBav7HyKs0fMIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SpLOr8/d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2E4606A337
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 18:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpLOr8/d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7941F000D9;
	Thu, 17 Dec 2026 18:07:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530830;
	bh=oHvBrbAeL88QWPa3RqUbVoWozDxo56cbBRbQISphfNY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SpLOr8/djibQvBiA1IR0Sr21CQ4VFCgG6ltZLbLSxskmOIjh1Rp6khuy3xQwBknSI
	 0p/BWag89pTVIKNQzJWR3ydMnP82TD6CX7rIPN/dCAcg2JK8ZLTbFM1BhbwBeb3Zmn
	 HifBEsvJSIQEhQSsmPBwYPdYCsIQimYPUy7aPK8chDoJKrfIjd5Zb8fJWyoyJFDRTo
	 +vq85LKJ6m76glaO5A7qlCXSeDAyGzUfD2Qlm1IthxtjzEm2ChWTnrjgL25gki9k6x
	 GJJyDo6CZ7ADCPT+soI7N60pXvuqejLETjGuY+ZoEjC+KO4X1enpjfXhMWwi+aAoRv
	 77sa3rutdEpyg==
Date: Thu, 17 Dec 2026 10:07:08 -0800
From: Oliver Upton <oupton@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Mark Brown <broonie@kernel.org>, Marc Zyngier <maz@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>, Aishwarya.TCV@arm.com,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev
Subject: Re: Test failures in pre_fault_memory_test in -next
Message-ID: <ayQkzIxEzp-lzqzW@kernel.org>
References: <05bb7edd-f998-4d04-ae1e-7be485380172@sirena.org.uk>
 <ayQSWe-Jrz0mGG-d@seanjc-mac.roam.internal>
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
In-Reply-To: <ayQSWe-Jrz0mGG-d@seanjc-mac.roam.internal>

On Thu, Dec 17, 2026 at 08:48:25AM -0800, Sean Christopherson wrote:
> On Thu, Dec 17, 2026, Mark Brown wrote:
> > Hi,
> > 
> > For the past day or two there have been failures in the
> > pre_fault_memory selftest on several arm64 platforms:
> > 
> > # selftests: kvm: pre_fault_memory_test
> > # Random seed: 0x18a30816
> > # Testing guest mode: PA-bits:40,  VA-bits:48,  4K pages
> > # Testing memory backing src type: anonymous
> > # Testing guest mode: PA-bits:40,  VA-bits:48, 64K pages
> > # Testing memory backing src type: anonymous
> > # Testing guest mode: PA-bits:36,  VA-bits:48,  4K pages
> > # Testing memory backing src type: anonymous
> > # Testing guest mode: PA-bits:36,  VA-bits:48, 64K pages
> > # Testing memory backing src type: anonymous
> > # 
> > # ==== Test Assertion Failure ====
> > #   pre_fault_memory_test.c:334: !ret
> > #   pid=3310 tid=3310 errno=16 - Device or resource busy
> > #      1	0x0000000000402687: test_pre_fault_dirty_ring at pre_fault_memory_test.c:334 (discriminator 4)
> > #      2	 (inlined by) main at pre_fault_memory_test.c:424 (discriminator 4)
> > #      3	0x0000ffc9bbdb251b: ?? ??:0
> > #      4	0x0000ffc9bbdb25fb: ?? ??:0
> > #      5	0x0000000000402c2f: _start at ??:?
> > #   KVM_PRE_FAULT_MEMORY failed, rc: -1 errno: 16 (Device or resource busy
> > not ok 51 selftests: kvm: pre_fault_memory_test # exit=254
> > 
> > That is on i.MX8MP-EVK (4xA53, GICv3), the Arm internal CI is also
> > seeing this on N1SDP and TX2.
> > 
> > Full log:
> > 
> >    https://lava.sirena.org.uk/scheduler/job/396018#L3652
> > 
> > I've got a bisect that shows this happening due to a merge with the
> > kvm-x86 tree in -next but I'm not sure how accurate that is:
> 
> I'm guessing it's spot on.  I suspect the issue is that the new testcase that came
> in via kvm-x86 commit 0a4c6ef2d632 ("KVM: selftests: Test KVM_PRE_FAULT_MEMORY
> against a full dirty ring") is colliding with comimt e0c6b1757f66 ("KVM: arm64:
> Initialise vCPU state before KVM_PRE_FAULT_MEMORY") from the KVM arm64 tree.
> 
> I think this will fix things?

Looks right to me, want to send a patch?

Thanks,
Oliver

> diff --git tools/testing/selftests/kvm/pre_fault_memory_test.c tools/testing/selftests/kvm/pre_fault_memory_test.c
> index 9588781fc540..1f4a7eedc916 100644
> --- tools/testing/selftests/kvm/pre_fault_memory_test.c
> +++ tools/testing/selftests/kvm/pre_fault_memory_test.c
> @@ -312,6 +312,8 @@ static void test_pre_fault_dirty_ring(void)
>         vm = vm_create(1);
>         vm_enable_dirty_ring(vm, TEST_RING_SIZE);
>         vcpu = vm_vcpu_add(vm, 0, NULL);
> +       kvm_arch_vm_finalize_vcpus(vm);
> +
>         gfns = vcpu_map_dirty_ring(vcpu);
> 
>         /* A ring entry is a host page. */

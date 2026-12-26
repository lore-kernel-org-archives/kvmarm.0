Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273437;
	b=kxbty1ftIxdFAP1s9BaDN/iuxsQeU2MWgs5CW6du2ET9pZwj//eJr2DeG3UuXEa8/e/5
	 q87HXjcOC26x2AaFDDLaK/rDflDA2gBe+KjwPcqW3nUfSG2hpCZf8OkT9OYhMwhuQVxkk
	 ZEIo2JkX9dhAsXqmabjE3UUFLSTXHuhci5a/vz+akUQ4P4LkSV80Nj2DEFwVTLqJeMCY+
	 nksz+tNWXFi+5+ea8asxbKTD7TMkgN15VHlRT45JtkNqDtrW18X4xx3Xr33atNc29SFsT
	 CRO4SRTOoJpvoz6Akxxkf18RCkKazmLVHbQ8CnOnKpGoekejXvh2a93Wc/b9DRaotEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273437;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yKT4QgOnAo4Um9WsqaOJhAzGVUaQ3feHcYYuDfpC2zw=;
	b=y7XI84S29S+k9HAlo27mdjRlo+IxQrI6HNQflJA+wRdXK0kufwN13qXD5YVyaNl9IpMS
	 hmXTYu/q7ubhcdIfbFF2SEh2DhZ9b/kiyledtOnIqYS1ll9TK08okMx0DYBQHwkuMTfFc
	 WvRs6AJoeYOSvI8kMdPFxzBhTUApKyCgs7kbi4hi5ihHupqelY2XSEl5WvNunZ9tKXB7V
	 G9BYOd6SR3+sIrkH5pq25zuRQ58W/0cL5hlUJ2cpOmG/suInGH3G1j1wyImLV/Yr4VirF
	 NmQr6/goMNJIG49U4B/XrlDW5668cshbgGeXJOwUa9/a0dRdSbfp4qO5Ps8r6WV8WPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofpI9PCW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7356606A31A;
	Sat, 26 Dec 2026 08:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofpI9PCW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15B251F000D9;
	Sat, 26 Dec 2026 08:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798273437;
	bh=yKT4QgOnAo4Um9WsqaOJhAzGVUaQ3feHcYYuDfpC2zw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ofpI9PCWxMa91TS6ZXV41+EH6E09iXh5rV0+GosU8vmfuH3pv5vZMQNp+XA8uHnzS
	 7c2CJKrWbjZgoGGdusX9oRssOYPE/7ehbzAVhJNzrcOBvK/+iI8MCmB2fmDn0w8TdM
	 UX/n3gdDidSIbJhlrINE9Q7mYvbQ6IqXMNVs2ZJFdDW8XM3nDYMT0gP5j3KVclAwrr
	 jxPKUOmLPrEqGbDh+mO4xVNytoGdDPYnRpG6taHJpng07TrVeQg7ixBEWEX9Ti4ARf
	 0h82kj3wK78QKXyIrHNrYLboa8do9MsaQlNidfdUQBKUdv+dyZ2nbhsq5A4zf1/x8x
	 1StkxPvACgeWA==
Message-ID: <sashiko-outbox-288732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 12/13] KVM: arm64: Document HDBSS buffer size ioctl
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tian Zheng" <zhengtian10@huawei.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261226080223.1666764-13-zhengtian10@huawei.com>
References: <20261226080223.1666764-1-zhengtian10@huawei.com>
 <20261226080223.1666764-13-zhengtian10@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 08:23:56 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] KVM: arm64: HDBSS capability and ring reservation ignore
  kvm_supports_hafdbs()
- [Medium] KVM: arm64: dirty ring silently overwrites HDBSS buffer size
  without doc
- [Medium] KVM: arm64: HDBSS buffer leak on error path in
  __kvm_vcpu_set_target()
- [Medium] KVM: arm64: HDBSS buffers retained indefinitely on idle or
  stopped vCPUs
- [Low] KVM: arm64: doc misstates post-disable -EBUSY duration for HDBSS
  buffer size
- [Low] KVM: arm64: doc misstates -EINVAL and same-size bypass for HDBSS
  buffer size
- [Low] KVM: arm64: KVM_CHECK_EXTENSION returns mutable HDBSS size
  locklessly on VM fd
--

commit bbb9e0f6ddc90f7fa69aaa8f8343807d100dc060
Author: Tian Zheng <zhengtian10@huawei.com>

KVM: arm64: Document HDBSS buffer size ioctl

This commit documents the KVM_CAP_ARM_HDBSS_BUFFER_SIZE VM capability in
Documentation/virt/kvm/api.rst, describing its parameters, return values,
dirty-ring interaction, and KVM_CHECK_EXTENSION behavior.

> diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.=
rst
> index 1bd73e9fad53e..fba295384e096 100644
> --- a/Documentation/virt/kvm/api.rst
> +++ b/Documentation/virt/kvm/api.rst
> @@ -9221,6 +9221,31 @@ enabled, cmma can't be enabled anymore and pfmfi a=
nd the storage key
>  interpretation are disabled. If cmma has already been enabled or the
>  hpage_2g module parameter is not set to 1, -EINVAL is returned.
> =20
> +7.48 KVM_CAP_ARM_HDBSS_BUFFER_SIZE
> +-----------------------------------
> +
> +:Architectures: arm64
> +:Target: VM
> +:Parameters: args[0] is the per-vCPU HDBSS buffer size in bytes
> +:Returns: 0 on success; -EINVAL if the size is invalid; -EBUSY if any
> +          vCPU still holds an allocated buffer (including briefly
> +          after a disable).  Setting the already-configured size is
> +          always allowed.

[Severity: Low]
Does the :Returns: line accurately describe when -EINVAL is returned and wh=
en
setting the already-configured size is allowed?

In arch/arm64/kvm/arm.c, kvm_vm_ioctl_enable_cap() returns -EINVAL for
non-zero cap->flags, unsupported HDBSS, or an active dirty ring before it
reaches the check that allows re-setting the current size.  Calling
KVM_ENABLE_CAP with the already-configured size in dirty-ring mode therefore
fails with -EINVAL rather than succeeding.

[Severity: Medium]
Can HDBSS buffers remain pinned indefinitely on idle or stopped vCPUs after
a disable or allocation failure?

kvm_arch_update_hw_dirty_mode() allocates buffers synchronously for all
vCPUs, but both the disable path and the mid-loop allocation-failure
fallback rely solely on KVM_REQ_RELOAD_STAGE2 to free them in
kvm_handle_reload_stage2().

Because that request is only handled inside KVM_RUN and does not unblock a
WFI-halted vCPU in kvm_vcpu_check_block() (or reach sleeping, suspended, or
paused vCPUs), up to SZ_2M per vCPU stays pinned indefinitely and
KVM_CAP_ARM_HDBSS_BUFFER_SIZE keeps failing with -EBUSY.

[Severity: Medium]
Does __kvm_vcpu_set_target() leak the HDBSS buffer when kvm_setup_vcpu()
fails?

If kvm_hdbss_enabled(kvm) is true, __kvm_vcpu_set_target() calls
kvm_arm_vcpu_alloc_hdbss(vcpu) before kvm_setup_vcpu(vcpu), but the error
path jumps to out_unlock without calling kvm_arm_vcpu_free_hdbss(vcpu).

Because the vCPU is never marked initialized, kvm_vcpu_first_run_init()
rejects KVM_RUN with -ENOEXEC, so kvm_handle_reload_stage2() can never run
to free it.  The pages stay pinned until vCPU destruction and
kvm_any_vcpu_hdbss_buffer() permanently forces -EBUSY on buffer size change=
s.

[ ... ]

> +It can be set any time HDBSS is off and takes effect at the next
> +enable.  Dirty-ring mode rejects it, as the size there is derived
> +from the ring size.

[Severity: Low]
Is it accurate to say the buffer size can be set any time HDBSS is off and
that post-disable -EBUSY occurs only briefly?

Because kvm_handle_reload_stage2() only frees vcpu->arch.hdbss.hdbss_pg
inside KVM_RUN, any vCPU halted in WFI, powered off, suspended, or paused
outside KVM_RUN retains its buffer and causes -EBUSY indefinitely after
HDBSS is disabled.

[Severity: Medium]
Should the dirty-ring interaction either reject enabling the ring after a
buffer size was configured, or document that the size is silently
overwritten?

Enabling KVM_CAP_DIRTY_LOG_RING first causes KVM_CAP_ARM_HDBSS_BUFFER_SIZE
to fail with -EINVAL, but enabling them in the reverse order succeeds and
kvm_arch_vcpu_create() -> kvm_arch_update_hdbss_buffer_size() then silently
overwrites kvm->arch.hdbss_buffer_size with the ring-derived size.

> +
> +KVM_CHECK_EXTENSION returns the maximum supported size (``SZ_2M``)
> +when queried without a VM, or the per-VM buffer size when queried
> +with a VM.  A return value of 0 means the system does not support
> +HDBSS.

[Severity: Low]
Should KVM_CHECK_EXTENSION return the same maximum size on a VM fd as on
/dev/kvm, and is the VM fd read missing synchronization?

Overloading KVM_CHECK_EXTENSION to return SZ_2M on /dev/kvm but the mutable
per-VM kvm->arch.hdbss_buffer_size (defaulting to PAGE_SIZE) on a VM fd
conflicts with section 4.4 of Documentation/virt/kvm/api.rst, which
encourages querying capabilities on the VM fd.

In addition, kvm_vm_ioctl_check_extension() reads
kvm->arch.hdbss_buffer_size without kvm->lock or READ_ONCE(), creating a
data race with concurrent KVM_ENABLE_CAP or vCPU creation writes.

[Severity: Medium]
Should HDBSS capability queries and dirty-ring reservation check
kvm_supports_hafdbs() instead of only system_supports_hdbss()?

kvm_arch_update_hw_dirty_mode() returns early unless kvm_supports_hafdbs()
is true (requiring CONFIG_ARM64_HW_AFDBM, ARM64_HW_DBM, and no DBM errata),
whereas has_vhe_hdbss() only checks VHE and the CPUID feature.

On a VHE host with FEAT_HDBSS where kvm_supports_hafdbs() is false,
KVM_CHECK_EXTENSION advertises SZ_2M instead of 0, buffer-size ioctls are
accepted with no effect, and kvm_cpu_dirty_log_size() wastes up to half of
every vCPU dirty ring reserving entries for HDBSS that can never be armed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226080223.1666=
764-1-zhengtian10@huawei.com?part=3D12

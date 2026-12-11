const std = @import("std");
const cpu = @import("cpu");
const ppu = @import("ppu");
const bus = @import("bus");
const mapper = @import("mapper");

pub const Nes = struct {
    Ppu: ppu.Ppu,
    Bus: bus.Bus,
    Cpu: cpu.Cpu,
    Mapper: mapper.Cartridge = undefined,

    pub fn init(self: *Nes) void {
        self.Cpu = .{
            .memory = @splat(0),
            .bus = &self.Bus,
        };
        self.Mapper = .{};
        self.Bus.cpu_ptr = &self.Cpu;
        self.Bus.ppu_ptr = &self.Ppu;
        self.Bus.catridge_ptr = &self.Mapper;
        self.Ppu = .{
            .nametable = @splat(0),
            .oam = @splat(0),
            .pattern_table = @splat(0),
            .cartridge = &self.Mapper,
        };
    }
};
